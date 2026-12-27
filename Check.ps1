$ErrorActionPreference='Stop'
if (-not ('BrotherPageCheck' -as [type])) {
Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
using System.ComponentModel;
public static class BrotherPageCheck {
 static string Name;
 [DllImport("winspool.drv", CharSet=CharSet.Unicode, SetLastError=true)]
 static extern bool OpenPrinter(string name, out IntPtr printer, IntPtr defaults);
 [DllImport("winspool.drv")] static extern bool ClosePrinter(IntPtr printer);
 [DllImport("winspool.drv", CharSet=CharSet.Unicode)]
 static extern int DocumentProperties(IntPtr hwnd,IntPtr printer,string name,IntPtr output,IntPtr input,int mode);
 [DllImport("winspool.drv", CharSet=CharSet.Unicode)]
 static extern int DeviceCapabilities(string name,string port,short cap,IntPtr output,IntPtr dm);
 [DllImport("gdi32.dll", CharSet=CharSet.Unicode, SetLastError=true)]
 static extern IntPtr CreateIC(string driver,string device,string port,IntPtr dm);
 [DllImport("gdi32.dll")] static extern int GetDeviceCaps(IntPtr dc,int idx);
 [DllImport("gdi32.dll")] static extern bool DeleteDC(IntPtr dc);
 public static bool Check(string port,string queue) { Name=queue;
   IntPtr h,dm=IntPtr.Zero,outdm=IntPtr.Zero;
   if (!OpenPrinter(Name,out h,IntPtr.Zero)) throw new Win32Exception();
   try {
     int n=DocumentProperties(IntPtr.Zero,h,Name,IntPtr.Zero,IntPtr.Zero,0);
     if(n<220) throw new Exception("Cannot get DEVMODE");
     dm=Marshal.AllocHGlobal(n); outdm=Marshal.AllocHGlobal(n);
     int max=DeviceCapabilities(Name,port,5,IntPtr.Zero,IntPtr.Zero);
     Console.WriteLine("DC_MAXEXTENT = {0:F1} x {1:F1} mm",(max&65535)/10.0,(max>>16)/10.0);
     bool passed=true;
     foreach(short[] size in new short[][]{new short[]{2100,2970},new short[]{2970,4200},new short[]{2100,4318},new short[]{2100,5000},new short[]{2100,9000},new short[]{2100,12000},new short[]{2970,12000}}) {
       if(DocumentProperties(IntPtr.Zero,h,Name,dm,IntPtr.Zero,2)!=1) throw new Exception("Read settings failed");
       // DEVMODEW fields. Ask the driver to validate a temporary, single-sided custom page.
       Marshal.WriteInt32(dm,72,(Marshal.ReadInt32(dm,72) & ~0x10000) | 0x100f);
       Marshal.WriteInt16(dm,76,1); Marshal.WriteInt16(dm,78,256);
       Marshal.WriteInt16(dm,80,size[1]); Marshal.WriteInt16(dm,82,size[0]);
       Marshal.WriteInt16(dm,94,1); Marshal.WriteInt16(dm,102,0);
       if(DocumentProperties(IntPtr.Zero,h,Name,outdm,dm,10)!=1) { Console.WriteLine("Validation failed"); passed=false; continue; }
       IntPtr dc=CreateIC("WINSPOOL",Name,null,outdm);
       if(dc==IntPtr.Zero) throw new Win32Exception();
       try {
         double w=GetDeviceCaps(dc,110)*25.4/GetDeviceCaps(dc,88);
         double l=GetDeviceCaps(dc,111)*25.4/GetDeviceCaps(dc,90);
         bool ok=Math.Abs(w-size[0]/10.0)<0.5 && Math.Abs(l-size[1]/10.0)<0.5;
         passed &= ok;
         Console.WriteLine("{0,5:F1} x {1,6:F1} mm -> DEVMODE {2,5:F1} x {3,6:F1} -> GDI {4,6:F2} x {5,7:F2} mm  {6}",
           size[0]/10.0,size[1]/10.0,Marshal.ReadInt16(outdm,82)/10.0,Marshal.ReadInt16(outdm,80)/10.0,w,l,ok?"OK":"MISMATCH");
       } finally { DeleteDC(dc); }
     }
     return passed;
   } finally { if(dm!=IntPtr.Zero) Marshal.FreeHGlobal(dm); if(outdm!=IntPtr.Zero) Marshal.FreeHGlobal(outdm); ClosePrinter(h); }
 }
}
'@
}
$q=Get-Printer | Where-Object DriverName -eq 'Brother MFC-J2340DW Printer' | Select-Object -First 1
if (!$q) {throw 'Brother MFC-J2340DW Printer queue not found'}
if (-not [BrotherPageCheck]::Check($q.PortName,$q.Name)) {exit 2}
