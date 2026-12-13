@echo off
title Obsidian Optimizer
fltmc >nul 2>&1
if errorlevel 1 (
  if "%~1"=="/elev" (
    echo Administrator rights are required. Right-click the file and choose Run as administrator.
    pause
    exit /b 1
  )
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/elev' -Verb RunAs"
  exit /b
)
if "%~1"=="/elev" set "OBS_ELEV=1"
set "OBS_BAT=%~f0"
start "" powershell -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -Command "try{$s=[IO.File]::ReadAllText('%~f0'); $i=$s.IndexOf('#PS'+'START'); $c=$s.Substring($i); Invoke-Expression $c }catch{ $m=$_.Exception.Message; try{ $o=$s.Substring(0,$i).Split([char]10).Count-1; $e=$null; [void][Management.Automation.Language.Parser]::ParseInput($c,[ref]$null,[ref]$e); if($e){ $m=((@($e)|Select-Object -First 6|ForEach-Object{'File line '+($_.Extent.StartLineNumber+$o)+': '+$_.Message}) -join [char]10) } }catch{}; try{ New-Item -ItemType Directory -Force C:\ProgramData\ObsidianOptimizer | Out-Null; Set-Content C:\ProgramData\ObsidianOptimizer\startup-error.txt $m }catch{}; Add-Type -AssemblyName PresentationFramework; [void][Windows.MessageBox]::Show($m,'Obsidian Optimizer - startup error') }"
exit /b
#PSSTART
$ErrorActionPreference='Stop'
$AppVersion='1.4.0'; $UpdRepo='Jqxxz/Obsidian-Optimizer-Releases'
$LogoB64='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'
# --- admin guard: this app only works elevated, so it re-launches itself elevated when needed
$isAdmin=([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if(-not $isAdmin){
  if($env:OBS_MODE -eq 'enforce'){ exit }
  if($env:OBS_BAT -and $env:OBS_ELEV -ne '1'){ try{ Start-Process -FilePath $env:OBS_BAT -ArgumentList '/elev' -Verb RunAs }catch{} }
  else{ Add-Type -AssemblyName PresentationFramework; [void][Windows.MessageBox]::Show('Administrator rights are required. Right-click the file and choose Run as administrator.','Obsidian Optimizer') }
  exit
}
# --- crisp rendering: DPI awareness must be set before the first window exists (no compile needed)
try{
  $ab=[AppDomain]::CurrentDomain.DefineDynamicAssembly((New-Object Reflection.AssemblyName('ObNative')),[Reflection.Emit.AssemblyBuilderAccess]::Run)
  $tb=$ab.DefineDynamicModule('ObNative').DefineType('ObDpi','Public,Class')
  $pm=$tb.DefinePInvokeMethod('SetProcessDpiAwarenessContext','user32.dll','Public,Static,PinvokeImpl',[Reflection.CallingConventions]::Standard,[bool],[Type[]]@([IntPtr]),[Runtime.InteropServices.CallingConvention]::Winapi,[Runtime.InteropServices.CharSet]::Auto)
  $pm.SetImplementationFlags([Reflection.MethodImplAttributes]::PreserveSig)
  [void]$tb.CreateType().GetMethod('SetProcessDpiAwarenessContext').Invoke($null,@([IntPtr](-4)))
}catch{}
# --- loading screen on its own thread so it keeps animating while the app loads
$SplashSync=[hashtable]::Synchronized(@{Msg='Starting...';Close=$false})
$SplashX=@'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
 WindowStyle="None" AllowsTransparency="True" Background="Transparent" Width="440" Height="320" ResizeMode="NoResize" ShowInTaskbar="False" Topmost="True"
 WindowStartupLocation="CenterScreen" UseLayoutRounding="True" SnapsToDevicePixels="True" TextOptions.TextFormattingMode="Display" TextOptions.TextRenderingMode="Grayscale" FontFamily="Segoe UI" Opacity="0">
 <Grid>
  <Border Margin="13" CornerRadius="6" Background="Black" Opacity="0.07"/><Border Margin="16" CornerRadius="6" Background="Black" Opacity="0.15"/>
  <Border Margin="18" CornerRadius="6" Background="#0f0f0f" BorderBrush="#2a2a2a" BorderThickness="1">
   <StackPanel VerticalAlignment="Center" HorizontalAlignment="Center">
    <Grid Width="130" Height="130" HorizontalAlignment="Center">
     <Ellipse x:Name="Ring" Width="96" Height="96" Stroke="#6e82a5" StrokeThickness="1" Opacity="0" RenderTransformOrigin="0.5,0.5"><Ellipse.RenderTransform><ScaleTransform x:Name="Rs" ScaleX="0.9" ScaleY="0.9"/></Ellipse.RenderTransform></Ellipse>
     <Ellipse Width="104" Height="104" Stroke="#262930" StrokeThickness="1"/>
     <Image x:Name="Lg" Width="76" Height="76" RenderOptions.BitmapScalingMode="HighQuality"/>
    </Grid>
    <TextBlock Text="OBSIDIAN OPTIMIZER" Foreground="#eceff4" FontSize="17" FontWeight="SemiBold" HorizontalAlignment="Center" Margin="0,10,0,0"/>
    <TextBlock Text="Windows 11 tweaking and cleaning" Foreground="#7a7a7a" FontSize="11.5" HorizontalAlignment="Center" Margin="0,3,0,18"/>
    <Border Width="240" Height="4" CornerRadius="2" Background="#1c1c1c" ClipToBounds="True"><Border Width="90" CornerRadius="2" Background="#3b82f6" HorizontalAlignment="Left"><Border.RenderTransform><TranslateTransform x:Name="Tx" X="-100"/></Border.RenderTransform></Border></Border>
    <TextBlock x:Name="Msg" Text="Starting..." Foreground="#9a9a9a" FontSize="11.5" HorizontalAlignment="Center" Margin="0,12,0,0"/>
   </StackPanel>
  </Border>
 </Grid>
</Window>
'@
$SplashCode=@'
Add-Type -AssemblyName PresentationFramework,PresentationCore,WindowsBase
$w=[Windows.Markup.XamlReader]::Parse($SX)
$bytes=[Convert]::FromBase64String($LogoB64); $ms=New-Object IO.MemoryStream(,$bytes)
$bi=New-Object System.Windows.Media.Imaging.BitmapImage; $bi.BeginInit(); $bi.CacheOption='OnLoad'; $bi.StreamSource=$ms; $bi.EndInit(); $bi.Freeze()
$w.FindName('Lg').Source=$bi; $w.Icon=$bi
function Dur($ms){ New-Object System.Windows.Duration([TimeSpan]::FromMilliseconds($ms)) }
$fw=[System.Windows.Media.Animation.RepeatBehavior]::Forever
$a=New-Object System.Windows.Media.Animation.DoubleAnimation(-100,250,(Dur 1300)); $a.RepeatBehavior=$fw
$w.FindName('Tx').BeginAnimation([System.Windows.Media.TranslateTransform]::XProperty,$a)
$rs=$w.FindName('Rs')
foreach($p in 'ScaleXProperty','ScaleYProperty'){ $b=New-Object System.Windows.Media.Animation.DoubleAnimation(0.9,1.35,(Dur 1800)); $b.RepeatBehavior=$fw; $rs.BeginAnimation([System.Windows.Media.ScaleTransform]::$p,$b) }
$c=New-Object System.Windows.Media.Animation.DoubleAnimation(0.55,0,(Dur 1800)); $c.RepeatBehavior=$fw; $w.FindName('Ring').BeginAnimation([System.Windows.UIElement]::OpacityProperty,$c)
$w.BeginAnimation([System.Windows.UIElement]::OpacityProperty,(New-Object System.Windows.Media.Animation.DoubleAnimation(0,1,(Dur 250))))
$sw=[Diagnostics.Stopwatch]::StartNew(); $mt=$w.FindName('Msg'); $closing=$false
$t=New-Object System.Windows.Threading.DispatcherTimer; $t.Interval=[TimeSpan]::FromMilliseconds(80)
$t.Add_Tick({
  if($mt.Text -ne $SS.Msg){ $mt.Text=$SS.Msg }
  if(-not $script:closing -and ($SS.Close -or $sw.Elapsed.TotalSeconds -gt 90)){
    $script:closing=$true; $t.Stop()
    $o=New-Object System.Windows.Media.Animation.DoubleAnimation(1,0,(Dur 250)); $o.Add_Completed({ $w.Close() })
    $w.BeginAnimation([System.Windows.UIElement]::OpacityProperty,$o)
  }
})
$t.Start()
[void]$w.ShowDialog()
'@
if($env:OBS_MODE -ne 'enforce'){ try{
  $srs=[runspacefactory]::CreateRunspace(); $srs.ApartmentState='STA'; $srs.ThreadOptions='UseNewThread'; $srs.Open()
  $srs.SessionStateProxy.SetVariable('SS',$SplashSync); $srs.SessionStateProxy.SetVariable('SX',$SplashX); $srs.SessionStateProxy.SetVariable('LogoB64',$LogoB64)
  $sps=[powershell]::Create(); $sps.Runspace=$srs; [void]$sps.AddScript($SplashCode); [void]$sps.BeginInvoke()
}catch{} }
try{
$SplashSync.Msg='Preparing system helpers...'
$ObSrc=@'
using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
public class ObWin { public int Pid; public bool Visible, Iconic, Cloaked, Full, Top; }
[StructLayout(LayoutKind.Sequential)] public struct ObRect { public int L, T, R, B; }
[StructLayout(LayoutKind.Sequential)] public struct ObMon { public int cb; public ObRect mon; public ObRect work; public uint flags; }
[StructLayout(LayoutKind.Sequential)] public struct ObMem { public uint len; public uint load; public ulong totPhys, availPhys, totPage, availPage, totVirt, availVirt, availExt; }
[StructLayout(LayoutKind.Sequential, Pack=1)] public struct ObTok { public int cnt; public long luid; public int attr; }
public static class Ob {
  delegate bool EnumProc(IntPtr h, IntPtr l);
  [DllImport("user32.dll")] static extern bool EnumWindows(EnumProc p, IntPtr l);
  [DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
  [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] static extern bool IsIconic(IntPtr h);
  [DllImport("user32.dll")] static extern bool GetWindowRect(IntPtr h, out ObRect r);
  [DllImport("user32.dll")] static extern IntPtr MonitorFromWindow(IntPtr h, uint f);
  [DllImport("user32.dll")] static extern bool GetMonitorInfo(IntPtr m, ref ObMon mi);
  [DllImport("user32.dll")] static extern IntPtr GetWindow(IntPtr h, uint cmd);
  [DllImport("user32.dll")] static extern int GetWindowLong(IntPtr h, int idx);
  [DllImport("user32.dll")] static extern IntPtr GetForegroundWindow();
  [DllImport("user32.dll")] static extern bool SetProcessDPIAware();
  [DllImport("user32.dll")] static extern bool SetProcessDpiAwarenessContext(IntPtr c);
  [DllImport("dwmapi.dll")] static extern int DwmGetWindowAttribute(IntPtr h, int attr, out int v, int size);
  [DllImport("kernel32.dll")] static extern bool GlobalMemoryStatusEx(ref ObMem m);
  [DllImport("kernel32.dll")] static extern IntPtr GetCurrentProcess();
  [DllImport("kernel32.dll")] static extern bool CloseHandle(IntPtr h);
  [DllImport("ntdll.dll")] static extern int NtSetSystemInformation(int cls, IntPtr info, int len);
  [DllImport("advapi32.dll")] static extern bool OpenProcessToken(IntPtr p, uint acc, out IntPtr tok);
  [DllImport("advapi32.dll", CharSet=CharSet.Unicode)] static extern bool LookupPrivilegeValue(string sys, string name, out long luid);
  [DllImport("advapi32.dll")] static extern bool AdjustTokenPrivileges(IntPtr tok, bool dis, ref ObTok n, int len, IntPtr prev, IntPtr ret);
  [DllImport("kernel32.dll")] static extern bool GetSystemTimes(out long idle, out long kernel, out long user);
  static long li = 0, lk = 0, lu = 0;
  public static double Cpu() { long i, k, u; GetSystemTimes(out i, out k, out u); long di = i - li, dk = k - lk, du = u - lu; li = i; lk = k; lu = u; long tot = dk + du; if (tot <= 0) return 0; double p = (tot - di) * 100.0 / tot; return p < 0 ? 0 : (p > 100 ? 100 : p); }
  public static double CpuSample(int ms) { long i1, k1, u1, i2, k2, u2; GetSystemTimes(out i1, out k1, out u1); System.Threading.Thread.Sleep(ms); GetSystemTimes(out i2, out k2, out u2); long tot = (k2 - k1) + (u2 - u1); if (tot <= 0) return 0; double p = (tot - (i2 - i1)) * 100.0 / tot; return p < 0 ? 0 : (p > 100 ? 100 : p); }
  public static double CpuBench(int ms, int threads) {
    long total = 0; object lk = new object(); DateTime end = DateTime.UtcNow.AddMilliseconds(ms);
    List<System.Threading.Thread> ts = new List<System.Threading.Thread>();
    for (int t = 0; t < threads; t++) {
      System.Threading.Thread th = new System.Threading.Thread(delegate () { long n = 0; uint x = 2463534242; while (DateTime.UtcNow < end) { for (int i = 0; i < 200000; i++) { x ^= x << 13; x ^= x >> 17; x ^= x << 5; n++; } } lock (lk) { total += n + (x & 1); } });
      th.Start(); ts.Add(th);
    }
    foreach (System.Threading.Thread w in ts) w.Join();
    return total / (ms / 1000.0) / 1e6;
  }
  public static double MemBench() {
    int size = 128 * 1024 * 1024; byte[] a = new byte[size]; byte[] b = new byte[size];
    for (int i = 0; i < size; i += 4096) a[i] = 1;
    System.Diagnostics.Stopwatch sw = System.Diagnostics.Stopwatch.StartNew(); int rounds = 8;
    for (int r = 0; r < rounds; r++) Buffer.BlockCopy(a, 0, b, 0, size);
    sw.Stop(); return (double)size * rounds / 1073741824.0 / sw.Elapsed.TotalSeconds;
  }
  [DllImport("user32.dll")] static extern bool SystemParametersInfo(uint a, uint b, IntPtr c, uint d);
  public static void Effects(bool on) {
    IntPtr v = new IntPtr(on ? 1 : 0);
    uint[] acts = new uint[] { 0x103F, 0x1003, 0x1005, 0x1007, 0x1013, 0x1015, 0x1017, 0x1019, 0x101B, 0x1025, 0x1043, 0x1009 };
    foreach (uint a in acts) { SystemParametersInfo(a, 0, v, 3); }
    SystemParametersInfo(0x25, on ? 1u : 0u, IntPtr.Zero, 3);
  }
  static bool priv = false;
  public static void Dpi() { try { if (!SetProcessDpiAwarenessContext(new IntPtr(-4))) SetProcessDPIAware(); } catch { try { SetProcessDPIAware(); } catch { } } }
  [DllImport("psapi.dll")] static extern bool EnumProcesses(uint[] ids, uint cb, out uint needed);
  public static int ProcCount() { uint[] a = new uint[4096]; uint n; EnumProcesses(a, (uint)(a.Length * 4), out n); return (int)(n / 4); }
  public static int FgPid() { uint p; GetWindowThreadProcessId(GetForegroundWindow(), out p); return (int)p; }
  public static double[] Mem() { ObMem m = new ObMem(); m.len = (uint)Marshal.SizeOf(typeof(ObMem)); GlobalMemoryStatusEx(ref m); return new double[] { m.load, m.totPhys / 1048576.0, m.availPhys / 1048576.0 }; }
  public static int MemCmd(int c) {
    if (!priv) { IntPtr tok; if (OpenProcessToken(GetCurrentProcess(), 0x28, out tok)) { ObTok tp = new ObTok(); tp.cnt = 1; tp.attr = 2; if (LookupPrivilegeValue(null, "SeProfileSingleProcessPrivilege", out tp.luid)) AdjustTokenPrivileges(tok, false, ref tp, 0, IntPtr.Zero, IntPtr.Zero); CloseHandle(tok); } priv = true; }
    IntPtr p = Marshal.AllocHGlobal(4); Marshal.WriteInt32(p, c); int r = NtSetSystemInformation(80, p, 4); Marshal.FreeHGlobal(p); return r;
  }
  public static List<ObWin> Windows() {
    List<ObWin> res = new List<ObWin>();
    EnumWindows(delegate (IntPtr h, IntPtr l) {
      uint pid; GetWindowThreadProcessId(h, out pid);
      ObWin w = new ObWin(); w.Pid = (int)pid;
      w.Visible = IsWindowVisible(h); w.Iconic = IsIconic(h);
      int c = 0; DwmGetWindowAttribute(h, 14, out c, 4); w.Cloaked = (c != 0);
      bool tool = (GetWindowLong(h, -20) & 0x80) != 0; bool owned = GetWindow(h, 4) != IntPtr.Zero;
      w.Top = !tool && !owned;
      ObRect r;
      if (w.Visible && !w.Iconic && GetWindowRect(h, out r)) {
        IntPtr m = MonitorFromWindow(h, 2); ObMon mi = new ObMon(); mi.cb = Marshal.SizeOf(typeof(ObMon));
        if (GetMonitorInfo(m, ref mi)) w.Full = (r.L <= mi.mon.L && r.T <= mi.mon.T && r.R >= mi.mon.R && r.B >= mi.mon.B);
      }
      res.Add(w); return true;
    }, IntPtr.Zero);
    return res;
  }
}
'@
try{
  $ObDir="$env:ProgramData\ObsidianOptimizer\bin"
  $ObH=([BitConverter]::ToString([Security.Cryptography.SHA1]::Create().ComputeHash([Text.Encoding]::UTF8.GetBytes($ObSrc))) -replace '-','').Substring(0,12)
  $ObDll="$ObDir\obn-$ObH.dll"
  if(-not (Test-Path -LiteralPath $ObDir)){ [void](New-Item -ItemType Directory -Force $ObDir); & icacls.exe $ObDir /inheritance:r /grant:r '*S-1-5-32-544:(OI)(CI)F' '*S-1-5-18:(OI)(CI)F' | Out-Null }
  $ObAcl=Get-Acl -LiteralPath $ObDir
  $ObSafe=(@($ObAcl.Access | Where-Object { $_.IdentityReference.Value -match 'Users|Everyone|Authenticated' -and "$($_.FileSystemRights)" -match 'Write|Modify|FullControl|CreateFiles|AppendData' }).Count -eq 0) -and ($ObAcl.Owner -match 'Administrators|SYSTEM|TrustedInstaller')
  if($ObSafe){
    if(-not (Test-Path -LiteralPath $ObDll)){ Add-Type -Language CSharp -TypeDefinition $ObSrc -OutputAssembly $ObDll -OutputType Library; Get-ChildItem -LiteralPath $ObDir -Filter 'obn-*.dll' -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne "obn-$ObH.dll" } | Remove-Item -Force -ErrorAction SilentlyContinue }
    Add-Type -Path $ObDll
  }
}catch{}
if(-not ('Ob' -as [type])){ Add-Type -Language CSharp -TypeDefinition $ObSrc }
[Ob]::Dpi()
Add-Type -AssemblyName PresentationFramework,PresentationCore,WindowsBase
try{ [Runtime.GCSettings]::LatencyMode=[Runtime.GCLatencyMode]::SustainedLowLatency }catch{}
$AppDir="$env:ProgramData\ObsidianOptimizer"; New-Item -ItemType Directory -Force $AppDir | Out-Null
$SnapFile="$AppDir\backup.json"; $LogFile="$AppDir\log.txt"
$Snap=@{}; $TaskMap=@{}; $Vis=@(); $Cat='Home'; $Init=$false; $RPDone=$false
$IdMap=@{'C/Graphics/AMD: disable ULPS'='C/AMD/AMD: disable ULPS';'C/Graphics/AMD: disable stutter mode'='C/AMD/AMD: disable stutter mode';'C/Graphics/AMD: disable compute preemption'='C/AMD/AMD: disable compute preemption';'C/Graphics/AMD: keep GPU powered'='C/AMD/AMD: keep GPU powered';'C/Power/AMD power slider: best performance'='C/AMD/AMD power slider: best performance';'C/Graphics/NVIDIA: disable telemetry tasks'='C/NVIDIA/NVIDIA: disable telemetry tasks';'R/Graphics/NVIDIA: telemetry opt-out (1)'='R/NVIDIA/NVIDIA: telemetry opt-out (1)';'R/Graphics/NVIDIA: telemetry opt-out (2)'='R/NVIDIA/NVIDIA: telemetry opt-out (2)';'R/Graphics/NVIDIA: telemetry opt-out (3)'='R/NVIDIA/NVIDIA: telemetry opt-out (3)';'R/Graphics/NVIDIA: control panel opt-out'='R/NVIDIA/NVIDIA: control panel opt-out';'A/Cleanup/Clear NVIDIA cache'='A/NVIDIA/Clear NVIDIA cache';'A/Cleanup/Clear NVIDIA driver installer files'='A/NVIDIA/Clear NVIDIA driver installer files';'A/Cleanup/Clear AMD cache'='A/AMD/Clear AMD cache';'A/Cleanup/Clear AMD driver installer files'='A/AMD/Clear AMD driver installer files';'R/Gaming/Disable fullscreen optimizations'='R/Graphics/Disable fullscreen optimizations';'R/Gaming/Honor fullscreen behavior'='R/Graphics/Honor fullscreen behavior';'R/Gaming/Hardware GPU scheduling'='R/Graphics/Hardware GPU scheduling';'R/Gaming/Disable Multiplane Overlay'='R/Graphics/Disable Multiplane Overlay';'R/Gaming/Windowed game optimizations'='R/Graphics/Windowed game optimizations';'R/Gaming/Games: stay on the DXGI flip path'='R/Graphics/Games: stay on the DXGI flip path';'R/Gaming/Games: EFSE feature flags off'='R/Graphics/Games: EFSE feature flags off';'R/Performance/Games GPU priority'='R/Graphics/Games GPU priority';'A/Cleanup/Clear DirectX shader cache'='A/Graphics/Clear DirectX shader cache';'R/Performance/Disable crash dump files'='R/Performance/Advanced: Disable crash dump files';'C/Graphics/NVIDIA: keep maximum clocks (disable dynamic P-states)'='C/NVIDIA/Advanced: NVIDIA keep maximum clocks (no dynamic P-states)';'C/Latency/Enable MSI mode for the graphics card'='C/Latency/Advanced: Enable MSI mode for the graphics card';'C/Latency/Enable MSI mode for network adapters'='C/Latency/Advanced: Enable MSI mode for network adapters'}
if(Test-Path $SnapFile){ try{ (Get-Content $SnapFile -Raw | ConvertFrom-Json).PSObject.Properties | ForEach-Object { $Snap[$_.Name]=$_.Value } }catch{} }
foreach($k in @($IdMap.Keys)){ if($Snap.ContainsKey($k)){ $Snap[$IdMap[$k]]=$Snap[$k]; $Snap.Remove($k) } }
function Save-Snap{ $Snap | ConvertTo-Json | Set-Content $SnapFile -Encoding UTF8 }
$AL=@{'@V'='HKCU\Software\Microsoft\Windows\CurrentVersion';'@A'='HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced';'@P'='HKLM\SOFTWARE\Policies\Microsoft\Windows';'@U'='HKCU\Software\Policies\Microsoft\Windows';'@C'='HKLM\SYSTEM\CurrentControlSet\Control';'@S'='HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile'}
function PK($k){ foreach($a in @($AL.Keys)){ if($k.StartsWith($a)){ $k=$AL[$a]+$k.Substring($a.Length) } }; $k -replace '^(HKLM|HKCU)\\','$1:\' }
function RegGet($k,$n){ try{ (Get-ItemProperty -LiteralPath (PK $k) -Name $n -ErrorAction Stop).$n }catch{ $null } }
function RegSet($k,$n,$v,$ty){ $pk=PK $k; if(-not (Test-Path -LiteralPath $pk)){ New-Item -Path $pk -Force -ErrorAction Stop | Out-Null }
  if($ty -eq 'D'){ Set-ItemProperty -LiteralPath $pk -Name $n -Value ([int]$v) -Type DWord -Force -ErrorAction Stop }else{ Set-ItemProperty -LiteralPath $pk -Name $n -Value ([string]$v) -Type String -Force -ErrorAction Stop } }
function RegDel($k,$n){ Remove-ItemProperty -LiteralPath (PK $k) -Name $n -Force -ErrorAction SilentlyContinue }
function RemoveApp($n){ Get-AppxPackage -AllUsers $n | Remove-AppxPackage -AllUsers -ErrorAction SilentlyContinue; try{ Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like $n } | Remove-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue | Out-Null }catch{} }

# ---------------------------------------------------------------- TWEAK DATA
# R~Cat~Name~Desc~Key~Value~Type~On~Off   (Off X = delete value)   S~service~Display~DefaultStart   T~task path
# C~Cat~Name~Desc~apply~revert~check      A~Cat~Name~Desc~code (one-shot action)
$Data=@'
A~Wifi~WI-FI INSTANT BOOST~One click: adapter tuned (roaming, band, MU-MIMO, beamforming, scans, power saving), all power plans to maximum Wi-Fi power, virtual adapters off, fastest DNS, clean reconnect. Fully undoable~#async Wifi-Boost
A~Wifi~Wi-Fi: undo the boost~Puts every Wi-Fi setting back to what it was~#async Wifi-Restore
A~Wifi~Wi-Fi: check signal and channel crowding~Shows your signal strength and which router channel is least crowded~#async Wifi-Report
A~AppDebloat~STEAM DEBLOAT~Autostart off, heavy web view options off, web helper priority lowered, caches and logs cleaned, lightweight shortcut~Steam-Debloat
A~AppDebloat~Steam: undo debloat~Restores the Steam autostart and every changed setting~Db-Undo 'steam' 'Steam debloat'
A~AppDebloat~EPIC GAMES DEBLOAT~Autostart off, Epic tasks off, web helper priority lowered, web cache, logs and crash reports cleaned~Epic-Debloat
A~AppDebloat~Epic Games: undo debloat~Restores the Epic autostart, tasks and every changed setting~Db-Undo 'epic' 'Epic Games debloat'
A~AppDebloat~DISCORD DEBLOAT~Autostart off, starts minimized, hardware acceleration off, all caches and logs cleaned~Discord-Debloat
A~AppDebloat~Discord: undo debloat~Restores the Discord autostart and settings~Db-Undo 'discord' 'Discord debloat'
A~AppDebloat~MICROSOFT STORE DEBLOAT~No auto updates or upgrade offers, no Store background activity or notifications, Store tasks off, cache cleaned, unused and promoted apps removed on request~Store-Debloat
A~AppDebloat~Microsoft Store: undo debloat~Restores the Store policies, background access and tasks (removed apps stay removed)~Db-Undo 'store' 'Microsoft Store debloat'
A~Inspector~CPU: model, topology and live speed~Intel or AMD generation, cores, hybrid P and E cores, cache groups, throttling right now~#async Insp-Cpu
A~Inspector~CPU: power settings of the active plan~Raw boost, energy preference, parking and idle values of your current plan~#async Insp-CpuPower
A~Inspector~Memory: sticks, speed, pools, commit and pagefile~RAM speed against rating, kernel pools, commit limit, pagefile and dump settings~#async Insp-Memory
A~Inspector~Memory: top programs and leak hints~The 20 programs using the most memory with handle counts~#async Insp-Procs
A~Inspector~Storage: drives, health, TRIM and controllers~SSD health, temperature, wear, write cache, TRIM state, NVMe or AHCI driver~#async Insp-Storage
A~Inspector~PCIe: link speed of graphics card, network and drives~Shows if a device runs at less than its maximum PCIe speed or width~#async Insp-Pci
A~Inspector~MSI mode of every PCI device~Which devices use message signaled interrupts~#async Insp-Msi
A~Inspector~IRQ resources~IRQ numbers and shared interrupts~#async Insp-Irq
A~Inspector~USB: controllers, hubs and devices~USB topology and which devices Windows may power down~#async Insp-Usb
A~Inspector~Network: adapters, offloads, RSS and advanced properties~Link speed, MTU, RSS queues, offloads, power options and bindings~#async Insp-Net
A~Inspector~Input: mouse, keyboard and HID devices~Gaming mouse and keyboard identification and Windows input settings~#async Insp-Input
A~Inspector~Graphics: driver, monitors and live GPU data~Driver versions, refresh rate, monitor names, NVIDIA clocks, power and PCIe link~#async Insp-Gpu
A~Inspector~System: Windows, virtual machine, laptop, VBS, pending restart~Capability and compatibility report, plus per-program compatibility and GPU settings~#async Insp-System
A~Inspector~Explorer: shell extensions~Extensions that slow Explorer and the right-click menu~#async Insp-Shell
A~Inspector~Recent changes~The last 60 entries of the Obsidian log~#async Insp-Recent
A~Inspector~Enable TRIM now~Turns SSD TRIM on if it was off and shows the result~#async (fsutil behavior set DisableDeleteNotify 0 | Out-String).Trim(); (fsutil behavior query DisableDeleteNotify | Out-String).Trim()
A~Presets~Roblox: FPS cap 60~Sets the Roblox frame rate limit through FastFlags (also works with Bloxstrap)~Rbx-Flag @{DFIntTaskSchedulerTargetFps=60} 'FPS cap 60'
A~Presets~Roblox: FPS cap 144~Sets the Roblox frame rate limit through FastFlags (also works with Bloxstrap)~Rbx-Flag @{DFIntTaskSchedulerTargetFps=144} 'FPS cap 144'
A~Presets~Roblox: FPS cap 240~Sets the Roblox frame rate limit through FastFlags (also works with Bloxstrap)~Rbx-Flag @{DFIntTaskSchedulerTargetFps=240} 'FPS cap 240'
A~Presets~Roblox: FPS cap unlimited~Sets the Roblox frame rate limit through FastFlags (also works with Bloxstrap)~Rbx-Flag @{DFIntTaskSchedulerTargetFps=9999} 'FPS cap unlimited'
A~Presets~Roblox: renderer Direct3D 11~Forces the Roblox graphics API, Direct3D 11 is the safe fast choice~Rbx-Flag @{FFlagDebugGraphicsPreferD3D11=$true;FFlagDebugGraphicsPreferVulkan=$false;FFlagDebugGraphicsPreferOpenGL=$false} 'renderer Direct3D 11'
A~Presets~Roblox: renderer Vulkan~Forces the Roblox graphics API, Direct3D 11 is the safe fast choice~Rbx-Flag @{FFlagDebugGraphicsPreferD3D11=$false;FFlagDebugGraphicsPreferVulkan=$true;FFlagDebugGraphicsPreferOpenGL=$false} 'renderer Vulkan'
A~Presets~Roblox: renderer OpenGL~Forces the Roblox graphics API, Direct3D 11 is the safe fast choice~Rbx-Flag @{FFlagDebugGraphicsPreferD3D11=$false;FFlagDebugGraphicsPreferVulkan=$false;FFlagDebugGraphicsPreferOpenGL=$true} 'renderer OpenGL'
A~Presets~Roblox: clear cache and logs~Deletes the Roblox download cache and logs, Roblox fetches what it needs again~Rbx-Clean
A~Presets~Roblox: remove FastFlags~Removes all FastFlag files so Roblox runs with its own defaults, a copy is kept~Rbx-Reset
A~Presets~Bloxstrap: back up configuration~Copies the settings and FastFlags of Bloxstrap, Fishstrap, Voidstrap or Lunastrap~Rbx-BackupStrap
A~Presets~Bloxstrap: restore last backup~Puts the last Bloxstrap backup back~Rbx-RestoreStrap
A~Presets~Fortnite: FPS cap 60~Sets the Fortnite frame rate limit in its config file~Fn-Cap 60
A~Presets~Fortnite: FPS cap 144~Sets the Fortnite frame rate limit in its config file~Fn-Cap 144
A~Presets~Fortnite: FPS cap 240~Sets the Fortnite frame rate limit in its config file~Fn-Cap 240
A~Presets~Fortnite: FPS cap unlimited~Sets the Fortnite frame rate limit in its config file~Fn-Cap 0
A~Presets~Fortnite: use DirectX 11~Switches the Fortnite renderer to DirectX 11~Fn-Rhi 'dx11'
A~Presets~Fortnite: use DirectX 12~Switches the Fortnite renderer to DirectX 12~Fn-Rhi 'dx12'
A~Presets~Fortnite: back up configuration~Saves GameUserSettings, Engine and Input config~Fn-Backup
A~Presets~Fortnite: restore last backup~Puts your last manual Fortnite backup back~Fn-Restore
A~Presets~Fortnite: reset configuration~Deletes the Fortnite settings after saving a backup~Fn-Reset
A~Presets~CS2: FPS cap 144~Writes fps_max into autoexec.cfg~Cs2-Cap 144
A~Presets~CS2: FPS cap 240~Writes fps_max into autoexec.cfg~Cs2-Cap 240
A~Presets~CS2: FPS cap 400~Writes fps_max into autoexec.cfg~Cs2-Cap 400
A~Presets~CS2: FPS cap unlimited~Writes fps_max into autoexec.cfg~Cs2-Cap 0
A~Presets~Minecraft Java: best memory settings~Sets memory (a quarter of your RAM, 2 to 8 GB) and smooth garbage collection for every launcher profile~Mc-Memory
A~Presets~Minecraft Java: restore launcher profiles~Puts the original launcher profiles back~Mc-Restore
C~Network~Disable ARP and NS offload~Lets the CPU answer ARP and neighbor requests instead of the network chip, fixes odd lag on some adapters~foreach($a in @(Get-NetAdapter -Physical -ErrorAction SilentlyContinue)){ foreach($n in 'ARP Offload','NS Offload'){ if(Get-NetAdapterAdvancedProperty -Name $a.Name -DisplayName $n -ErrorAction SilentlyContinue){ Set-NetAdapterAdvancedProperty -Name $a.Name -DisplayName $n -DisplayValue 'Disabled' -ErrorAction SilentlyContinue } } }~foreach($a in @(Get-NetAdapter -Physical -ErrorAction SilentlyContinue)){ foreach($n in 'ARP Offload','NS Offload'){ if(Get-NetAdapterAdvancedProperty -Name $a.Name -DisplayName $n -ErrorAction SilentlyContinue){ Set-NetAdapterAdvancedProperty -Name $a.Name -DisplayName $n -DisplayValue 'Enabled' -ErrorAction SilentlyContinue } } }~$p=@(Get-NetAdapter -Physical -ErrorAction SilentlyContinue | ForEach-Object { foreach($n in 'ARP Offload','NS Offload'){ Get-NetAdapterAdvancedProperty -Name $_.Name -DisplayName $n -ErrorAction SilentlyContinue } }); ($p.Count -gt 0) -and (@($p | Where-Object { $_.DisplayValue -ne 'Disabled' }).Count -eq 0)
C~Network~Disable Wake on LAN~Network cards no longer wake the PC or keep it half awake, fewer random wake-ups~Get-NetAdapter -Physical -ErrorAction SilentlyContinue | ForEach-Object { Set-NetAdapterPowerManagement -Name $_.Name -WakeOnMagicPacket Disabled -WakeOnPattern Disabled -ErrorAction SilentlyContinue }~Get-NetAdapter -Physical -ErrorAction SilentlyContinue | ForEach-Object { Set-NetAdapterPowerManagement -Name $_.Name -WakeOnMagicPacket Enabled -WakeOnPattern Enabled -ErrorAction SilentlyContinue }~$p=@(Get-NetAdapter -Physical -ErrorAction SilentlyContinue | ForEach-Object { Get-NetAdapterPowerManagement -Name $_.Name -ErrorAction SilentlyContinue }); ($p.Count -gt 0) -and (@($p | Where-Object { $_.WakeOnMagicPacket -eq 'Enabled' -or $_.WakeOnPattern -eq 'Enabled' }).Count -eq 0)
A~Turbo~Freeze background apps while gaming ON~Browsers, OneDrive, chat and Epic web helpers are frozen during Turbo and resume afterwards (default)~Remove-Item -LiteralPath "$AppDir\turbo-nosuspend.flag" -Force -ErrorAction SilentlyContinue
A~Turbo~Freeze background apps while gaming OFF~Turbo will not touch your browser or chat apps~Set-Content -LiteralPath "$AppDir\turbo-nosuspend.flag" -Value 1
A~Turbo~Background Auto Turbo ON~Starts at every login and watches for your games even when Obsidian is closed, stops Turbo when the game closes~Install-TurboWatch; [void][Windows.MessageBox]::Show('Background Auto Turbo is on. It runs at every login and starts Turbo when one of your games starts. Turn it off here at any time.','Obsidian Optimizer','OK','Information')
A~Turbo~Background Auto Turbo OFF~Removes the background watcher~Remove-TurboWatch; [void][Windows.MessageBox]::Show('Background Auto Turbo is off.','Obsidian Optimizer','OK','Information')
A~Network~DNS speed test~Compares Cloudflare, Google, Quad9, OpenDNS, AdGuard and CleanBrowsing against your current DNS~#async Dns-Test
A~Network~Set the fastest DNS~Tests all of them and switches your adapters to the fastest one if it is clearly better, the old setting is saved~#async Dns-Apply
A~Network~Restore the original DNS~Puts your adapters back to the DNS settings they had before~#async Dns-Restore
A~Backup~Export my tweak profile~Saves every tweak you have applied into a file you can load on another PC~Add-Type -AssemblyName System.Windows.Forms; $d=New-Object System.Windows.Forms.SaveFileDialog; $d.Filter='Obsidian profile (*.json)|*.json'; $d.FileName='obsidian-profile.json'; if($d.ShowDialog() -eq 'OK'){ $ids=@(@($Vis | Where-Object { $_.Type -ne 'A' -and $_.Cur } | ForEach-Object { $_.Id }) + @(Get-Profile) | Select-Object -Unique); ConvertTo-Json -InputObject @($ids) | Set-Content -LiteralPath $d.FileName -Encoding UTF8 }
A~Backup~Import a tweak profile~Loads a profile file and marks its tweaks, then press Apply at the bottom~Add-Type -AssemblyName System.Windows.Forms; $d=New-Object System.Windows.Forms.OpenFileDialog; $d.Filter='Obsidian profile (*.json)|*.json'; if($d.ShowDialog() -eq 'OK'){ $ids=@(Get-Content -LiteralPath $d.FileName -Raw | ConvertFrom-Json); $c=0; foreach($e in $Vis){ if($e.Type -ne 'A' -and ($ids -contains $e.Id) -and -not $e.Cur){ $e.Want=$true; $c++ } }; Update-Pending; Show-Page $Cat; [void][Windows.MessageBox]::Show("$c tweaks were marked. Press Apply at the bottom to apply them.",'Obsidian Optimizer','OK','Information') }
A~Turbo~TURBO ON - extreme performance mode~Temporary max power plan, background squeeze, services paused, game priority, RAM purge, 0.5 ms timer, GPU power boost~#async Turbo-On
A~Turbo~TURBO OFF - restore everything~Puts every changed setting, program priority and service back exactly as it was~#async Turbo-Off
A~Turbo~Turbo status~Shows what Turbo changed right now~#async Turbo-Status
A~Turbo~Auto Turbo ON~Starts Turbo when a known game starts and stops it when the game closes, works while Obsidian is open~Set-Content -LiteralPath "$AppDir\turbo-auto.flag" -Value 1; $TurboT.Start()
A~Turbo~Auto Turbo OFF~Stops watching for games~Remove-Item -LiteralPath "$AppDir\turbo-auto.flag" -Force -ErrorAction SilentlyContinue; $TurboT.Stop()
A~Turbo~Add a game to Auto Turbo~Pick the game .exe so Auto Turbo and the Turbo priority boost recognise it~Add-Type -AssemblyName System.Windows.Forms; $d=New-Object System.Windows.Forms.OpenFileDialog; $d.Filter='Programs (*.exe)|*.exe'; $d.Title='Choose the game program'; if($d.ShowDialog() -eq 'OK'){ Add-Content -LiteralPath "$AppDir\turbo-games.txt" -Value ([IO.Path]::GetFileNameWithoutExtension($d.FileName)) }
A~Essentials~Select all essentials~Marks every tweak on this page, then press Apply at the bottom~foreach($e in $Vis){ if($e.Type -ne 'A' -and $EssNames -contains $e.Name){ $e.Want=$true } }; Show-Page 'Essentials'; Update-Pending
R~Privacy~Disable telemetry~Minimum diagnostic data via policy~@P\DataCollection~AllowTelemetry~D~0~X
R~Privacy~Disable feedback prompts~No more feedback notifications~@P\DataCollection~DoNotShowFeedbackNotifications~D~1~X
R~Privacy~Disable advertising ID~Stops cross-app ad profiling~@V\AdvertisingInfo~Enabled~D~0~1
R~Privacy~Disable activity feed~Turns off the Timeline activity feed~@P\System~EnableActivityFeed~D~0~X
R~Privacy~Disable activity publishing~Stops publishing activity history~@P\System~PublishUserActivities~D~0~X
R~Privacy~Disable activity upload~Stops syncing activity to the cloud~@P\System~UploadUserActivities~D~0~X
R~Privacy~Disable location services~Policy switch for location access~@P\LocationAndSensors~DisableLocation~D~1~X
R~Privacy~Disable consumer features~Blocks promoted app auto-installs~@P\CloudContent~DisableWindowsConsumerFeatures~D~1~X
R~Privacy~Disable Spotlight features~Removes Spotlight suggestions~@U\CloudContent~DisableWindowsSpotlightFeatures~D~1~X
R~Privacy~Disable tailored experiences~No diagnostics-based tips and ads~@U\CloudContent~DisableTailoredExperiencesWithDiagnosticData~D~1~X
R~Privacy~Disable Start suggestions~Hides promoted apps in Start~@V\ContentDeliveryManager~SubscribedContent-338388Enabled~D~0~1
R~Privacy~Disable tips and tricks~Stops tip notifications~@V\ContentDeliveryManager~SubscribedContent-338389Enabled~D~0~1
R~Privacy~Disable Settings suggestions~Hides suggested content in Settings~@V\ContentDeliveryManager~SubscribedContent-338393Enabled~D~0~1
R~Privacy~Disable lock screen suggestions~Hides suggestions on the lock screen~@V\ContentDeliveryManager~SubscribedContent-353696Enabled~D~0~1
R~Privacy~Disable welcome experience~Skips the post-update welcome page~@V\ContentDeliveryManager~SubscribedContent-310093Enabled~D~0~1
R~Privacy~Disable pane suggestions~Hides system pane suggestions~@V\ContentDeliveryManager~SystemPaneSuggestionsEnabled~D~0~1
R~Privacy~Stop silent app installs~Prevents silently installed promo apps~@V\ContentDeliveryManager~SilentInstalledAppsEnabled~D~0~1
R~Privacy~Stop OEM preinstalls~Prevents OEM promo app installs~@V\ContentDeliveryManager~OemPreInstalledAppsEnabled~D~0~1
R~Privacy~Stop preinstalled apps~Prevents preinstalled promo apps~@V\ContentDeliveryManager~PreInstalledAppsEnabled~D~0~1
R~Privacy~Disable web results in Start~No Bing results in Start search~@U\Explorer~DisableSearchBoxSuggestions~D~1~X
R~Privacy~Disable web search~Search policy: no web queries~@P\Windows Search~DisableWebSearch~D~1~X
R~Privacy~Disable Cortana~Policy switch for Cortana~@P\Windows Search~AllowCortana~D~0~X
R~Privacy~Disable search highlights~Hides search box doodles~@V\SearchSettings~IsDynamicSearchBoxEnabled~D~0~1
R~Privacy~Disable error reporting~Turns off Windows Error Reporting~HKLM\SOFTWARE\Microsoft\Windows\Windows Error Reporting~Disabled~D~1~0
R~Privacy~Disable handwriting sharing~Stops handwriting data sharing~@P\TabletPC~PreventHandwritingDataSharing~D~1~X
R~Privacy~Disable ink collection~Stops implicit ink collection~HKCU\Software\Microsoft\InputPersonalization~RestrictImplicitInkCollection~D~1~0
R~Privacy~Disable typing collection~Stops implicit typing collection~HKCU\Software\Microsoft\InputPersonalization~RestrictImplicitTextCollection~D~1~0
R~Privacy~Hide language list from sites~Stops sites reading your language list~HKCU\Control Panel\International\User Profile~HttpAcceptLanguageOptOut~D~1~0
R~Privacy~Disable app launch tracking~Stops tracking launched programs~@A~Start_TrackProgs~D~0~1
R~Privacy~Disable Remote Assistance~Blocks Remote Assistance invitations~@C\Remote Assistance~fAllowToGetHelp~D~0~1
R~Privacy~Disable Windows Copilot~Policy switch for Copilot~@U\WindowsCopilot~TurnOffWindowsCopilot~D~1~X
R~Privacy~Disable Recall analysis~Blocks AI snapshot data analysis~@U\WindowsAI~DisableAIDataAnalysis~D~1~X
R~Privacy~Disable Widgets~Policy switch for Widgets and News~HKLM\SOFTWARE\Policies\Microsoft\Dsh~AllowNewsAndInterests~D~0~X
R~Privacy~Disable CEIP~Customer Experience Improvement Program off~HKLM\SOFTWARE\Policies\Microsoft\SQMClient\Windows~CEIPEnable~D~0~X
R~Privacy~Disable application telemetry~Turns off app compat telemetry~@P\AppCompat~AITEnable~D~0~X
R~Privacy~Disable Steps Recorder~Turns off the problem steps recorder~@P\AppCompat~DisableUAR~D~1~X
R~Privacy~Disable clipboard cloud sync~Keeps clipboard on this device~@P\System~AllowCrossDeviceClipboard~D~0~X
R~Privacy~Disable online speech~Online speech recognition off~HKCU\Software\Microsoft\Speech_OneCore\Settings\OnlineSpeechPrivacy~HasAccepted~D~0~X
R~Privacy~Block Insider builds~Prevents preview build enrollment~@P\PreviewBuilds~AllowBuildPreview~D~0~X
R~Privacy~Edge: disable startup boost~Stops Edge preloading at logon~HKLM\SOFTWARE\Policies\Microsoft\Edge~StartupBoostEnabled~D~0~X
R~Privacy~Edge: disable background mode~Edge stops running after close~HKLM\SOFTWARE\Policies\Microsoft\Edge~BackgroundModeEnabled~D~0~X
R~Privacy~Edge: disable metrics~Stops Edge usage reporting~HKLM\SOFTWARE\Policies\Microsoft\Edge~MetricsReportingEnabled~D~0~X
R~Privacy~Edge: disable shopping assistant~Removes shopping popups~HKLM\SOFTWARE\Policies\Microsoft\Edge~EdgeShoppingAssistantEnabled~D~0~X
R~Performance~Remove startup delay~Startup apps launch without the artificial delay~@V\Explorer\Serialize~StartupDelayInMSec~D~0~X
R~Performance~Faster menu response~Shortens menu show delay~HKCU\Control Panel\Desktop~MenuShowDelay~S~0~400
R~Performance~Faster hover time~Shortens mouse hover delay~HKCU\Control Panel\Mouse~MouseHoverTime~S~10~400
R~Performance~Faster service shutdown~Services get 2s to stop at shutdown~@C~WaitToKillServiceTimeout~S~2000~5000
R~Performance~Auto-end hung tasks~Closes unresponsive apps at logoff~HKCU\Control Panel\Desktop~AutoEndTasks~S~1~0
R~Performance~Shorter hung app timeout~Hung apps flagged after 2s~HKCU\Control Panel\Desktop~HungAppTimeout~S~2000~5000
R~Performance~Shorter app kill timeout~Apps get 2s to close at shutdown~HKCU\Control Panel\Desktop~WaitToKillAppTimeout~S~2000~20000
R~Performance~Keep kernel in RAM~Disables paging of kernel code (needs plenty of RAM)~@C\Session Manager\Memory Management~DisablePagingExecutive~D~1~0
R~Performance~Disable Prefetcher~Turns off boot and app prefetching~@C\Session Manager\Memory Management\PrefetchParameters~EnablePrefetcher~D~0~3
R~Performance~Disable Superfetch flag~Turns off Superfetch preloading~@C\Session Manager\Memory Management\PrefetchParameters~EnableSuperfetch~D~0~3
R~Performance~Foreground priority boost~Short fixed quanta, favors the active app~@C\PriorityControl~Win32PrioritySeparation~D~38~2
R~Performance~Multimedia responsiveness~Reserves 0 percent CPU for background tasks~@S~SystemResponsiveness~D~0~20
R~Performance~Remove network throttling~Disables multimedia network throttling~@S~NetworkThrottlingIndex~D~-1~10
R~Graphics~Games GPU priority~Raises GPU priority for games~@S\Tasks\Games~GPU Priority~D~8~2
R~Performance~Games CPU priority~Raises CPU priority for games~@S\Tasks\Games~Priority~D~6~2
R~Performance~Games scheduling category~Scheduler treats games as high~@S\Tasks\Games~Scheduling Category~S~High~Medium
R~Performance~Games I/O priority~High disk priority for games~@S\Tasks\Games~SFIO Priority~S~High~Normal
R~Performance~Disable power throttling~Stops Windows throttling background apps~@C\Power\PowerThrottling~PowerThrottlingOff~D~1~X
R~Performance~Disable Fault Tolerant Heap~Turns off FTH heap workarounds~HKLM\SOFTWARE\Microsoft\FTH~Enabled~D~0~1
R~Performance~Disable background apps~Stops Store apps running in background~@V\BackgroundAccessApplications~GlobalUserDisabled~D~1~0
R~Performance~Background apps policy~Policy: force apps not to run in background~@P\AppPrivacy~LetAppsRunInBackground~D~2~X
R~Performance~Best-performance visual effects~Switches Visual Effects to performance~@V\Explorer\VisualEffects~VisualFXSetting~D~2~0
R~Performance~Disable minimize animation~Windows minimize instantly~HKCU\Control Panel\Desktop\WindowMetrics~MinAnimate~S~0~1
R~Performance~Disable taskbar animations~Removes taskbar animations~@A~TaskbarAnimations~D~0~1
R~Performance~Disable list fade~Removes list selection fade~@A~ListviewAlphaSelect~D~0~1
R~Performance~Disable list shadows~Removes desktop icon label shadows~@A~ListviewShadow~D~0~1
R~Performance~Disable Aero Peek~Turns off desktop peek preview~HKCU\Software\Microsoft\Windows\DWM~EnableAeroPeek~D~0~1
R~Performance~Disable transparency~Turns off acrylic and mica effects~@V\Themes\Personalize~EnableTransparency~D~0~1
C~Performance~Disable memory compression~Saves CPU on systems with plenty of RAM~Disable-MMAgent -MemoryCompression~Enable-MMAgent -MemoryCompression~-not (Get-MMAgent).MemoryCompression
R~Gaming~Disable Game DVR~Turns off background recording~HKCU\System\GameConfigStore~GameDVR_Enabled~D~0~1
R~Gaming~Disable Game DVR policy~Policy-level Game DVR off~@P\GameDVR~AllowGameDVR~D~0~X
R~Gaming~Disable background capture~Stops app capture in background~@V\GameDVR~AppCaptureEnabled~D~0~1
R~Graphics~Disable fullscreen optimizations~Global exclusive fullscreen behavior~HKCU\System\GameConfigStore~GameDVR_FSEBehaviorMode~D~2~0
R~Graphics~Honor fullscreen behavior~Applies the fullscreen setting globally~HKCU\System\GameConfigStore~GameDVR_HonorUserFSEBehaviorMode~D~1~0
R~Graphics~Hardware GPU scheduling~Enables HAGS (needs supported GPU and driver)~HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers~HwSchMode~D~2~1
R~Graphics~Disable Multiplane Overlay~Fixes flicker on some GPUs~HKLM\SOFTWARE\Microsoft\Windows\Dwm~OverlayTestMode~D~5~X
R~Graphics~Windowed game optimizations~VRR and flip model for windowed games~HKCU\Software\Microsoft\DirectX\UserGpuPreferences~DirectXUserGlobalSettings~S~VRROptimizeEnable=1;SwapEffectUpgradeEnable=1;~X
R~Gaming~Disable Game Bar startup panel~Hides the Game Bar tip~HKCU\Software\Microsoft\GameBar~ShowStartupPanel~D~0~1
R~Gaming~Disable Game Bar controller button~Stops controller opening Game Bar~HKCU\Software\Microsoft\GameBar~UseNexusForGameBarEnabled~D~0~1
R~Gaming~Disable mouse acceleration~Turns off Enhance pointer precision~HKCU\Control Panel\Mouse~MouseSpeed~S~0~1
R~Gaming~Mouse threshold 1 off~Raw 1:1 pointer movement~HKCU\Control Panel\Mouse~MouseThreshold1~S~0~6
R~Gaming~Mouse threshold 2 off~Raw 1:1 pointer movement~HKCU\Control Panel\Mouse~MouseThreshold2~S~0~10
R~Gaming~Shorter keyboard repeat delay~Keys repeat sooner~HKCU\Control Panel\Keyboard~KeyboardDelay~S~0~1
R~Gaming~Disable Sticky Keys prompt~No popup when pressing Shift 5 times~HKCU\Control Panel\Accessibility\StickyKeys~Flags~S~506~510
R~Gaming~Disable Filter Keys prompt~No popup when holding Shift~HKCU\Control Panel\Accessibility\Keyboard Response~Flags~S~122~126
R~Gaming~Disable Toggle Keys prompt~No popup when holding Num Lock~HKCU\Control Panel\Accessibility\ToggleKeys~Flags~S~58~62
C~Power~Ultimate Performance plan~Activates the hidden max-performance scheme~powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 e9a42b02-d5df-448d-aa00-03f14749eb61 | Out-Null; powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61; if($LASTEXITCODE -ne 0){ powercfg -setactive SCHEME_MIN }~powercfg -setactive SCHEME_BALANCED~(powercfg /getactivescheme) -match 'e9a42b02-d5df-448d-aa00-03f14749eb61|8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c'
C~Power~Disable USB selective suspend~Keeps USB devices powered~powercfg -setacvalueindex SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226 0; powercfg -setactive SCHEME_CURRENT~powercfg -setacvalueindex SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226 1; powercfg -setactive SCHEME_CURRENT
C~Power~Disable PCIe link power saving~Turns off ASPM on AC power~powercfg -setacvalueindex SCHEME_CURRENT SUB_PCIEXPRESS ASPM 0; powercfg -setactive SCHEME_CURRENT~powercfg -setacvalueindex SCHEME_CURRENT SUB_PCIEXPRESS ASPM 1; powercfg -setactive SCHEME_CURRENT
C~Power~Processor minimum 100 percent~Prevents CPU downclocking on AC~powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR PROCTHROTTLEMIN 100; powercfg -setactive SCHEME_CURRENT~powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR PROCTHROTTLEMIN 5; powercfg -setactive SCHEME_CURRENT
C~Power~Never spin down disks~Disk timeout off on AC~powercfg /change disk-timeout-ac 0~powercfg /change disk-timeout-ac 20
C~Power~Disable hibernation~Removes hiberfil.sys and frees disk space~powercfg /hibernate off~powercfg /hibernate on~-not (Test-Path "$env:SystemDrive\hiberfil.sys" -Force)
R~Power~Disable Fast Startup~Full shutdowns instead of hybrid boot~@C\Session Manager\Power~HiberbootEnabled~D~0~1
C~Network~Disable Nagle's algorithm~Lower latency for small packets~Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces' | ForEach-Object { New-ItemProperty $_.PSPath -Name TcpAckFrequency -Value 1 -PropertyType DWord -Force | Out-Null; New-ItemProperty $_.PSPath -Name TCPNoDelay -Value 1 -PropertyType DWord -Force | Out-Null }~Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces' | ForEach-Object { Remove-ItemProperty $_.PSPath -Name TcpAckFrequency,TCPNoDelay -ErrorAction SilentlyContinue }
C~Network~Disable Teredo~Turns off Teredo tunneling~netsh interface teredo set state disabled~netsh interface teredo set state default
C~Network~Disable ISATAP~Turns off ISATAP tunneling~netsh interface isatap set state disabled~netsh interface isatap set state default
C~Network~Disable 6to4~Turns off 6to4 tunneling~netsh interface 6to4 set state disabled~netsh interface 6to4 set state default
C~Network~Enable ECN~Explicit Congestion Notification on~netsh int tcp set global ecncapability=enabled~netsh int tcp set global ecncapability=disabled
C~Network~Cloudflare DNS~Sets 1.1.1.1 on active adapters~Get-NetAdapter -Physical | Where-Object Status -eq 'Up' | Set-DnsClientServerAddress -ServerAddresses '1.1.1.1','1.0.0.1'~Get-NetAdapter -Physical | Where-Object Status -eq 'Up' | Set-DnsClientServerAddress -ResetServerAddresses~(Get-DnsClientServerAddress -AddressFamily IPv4 | ForEach-Object ServerAddresses) -contains '1.1.1.1'
C~Network~Disable adapter power saving~Stops Windows powering off adapters~Get-NetAdapter -Physical | ForEach-Object { Disable-NetAdapterPowerManagement -Name $_.Name -NoRestart -ErrorAction SilentlyContinue }~Get-NetAdapter -Physical | ForEach-Object { Enable-NetAdapterPowerManagement -Name $_.Name -NoRestart -ErrorAction SilentlyContinue }
R~Network~Disable LLMNR~Blocks multicast name resolution~HKLM\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient~EnableMulticast~D~0~X
R~Network~Disable Delivery Optimization~No peer-to-peer update sharing~@P\DeliveryOptimization~DODownloadMode~D~0~X
R~Interface~Show file extensions~Always show extensions~@A~HideFileExt~D~0~1
R~Interface~Show hidden files~Reveals hidden files and folders~@A~Hidden~D~1~2
R~Interface~Show full path in title~Full path in Explorer title bar~@V\Explorer\CabinetState~FullPath~D~1~0
R~Interface~Open Explorer to This PC~Instead of Home~@A~LaunchTo~D~1~X
R~Interface~Hide recent files~Hides recent files in Explorer~@V\Explorer~ShowRecent~D~0~1
R~Interface~Hide frequent folders~Hides frequent folders in Explorer~@V\Explorer~ShowFrequent~D~0~1
R~Interface~Left-align taskbar~Classic taskbar alignment~@A~TaskbarAl~D~0~1
R~Interface~Hide Task View button~Removes the button from the taskbar~@A~ShowTaskViewButton~D~0~1
R~Interface~Hide Chat button~Removes Teams chat button~@A~TaskbarMn~D~0~1
R~Interface~Hide taskbar search~Removes the search box~@V\Search~SearchboxTaskbarMode~D~0~1
R~Interface~Hide Start recommendations~Hides the Recommended section~@A~Start_IrisRecommendations~D~0~1
R~Interface~Hide Start account alerts~Hides account notifications in Start~@A~Start_AccountNotifications~D~0~1
R~Interface~Disable Aero Shake~Disables shake-to-minimize~@A~DisallowShaking~D~1~X
R~Interface~Seconds in taskbar clock~Shows seconds~@A~ShowSecondsInSystemClock~D~1~0
R~Interface~Dark mode (apps)~Dark theme for apps~@V\Themes\Personalize~AppsUseLightTheme~D~0~1
R~Interface~Dark mode (system)~Dark theme for taskbar and Start~@V\Themes\Personalize~SystemUsesLightTheme~D~0~1
R~Interface~Disable lock screen~Skips straight to sign-in~@P\Personalization~NoLockScreen~D~1~X
R~Interface~Full-quality wallpaper~No JPEG compression on wallpaper~HKCU\Control Panel\Desktop~JPEGImportQuality~D~100~X
R~Interface~Remove Shortcut suffix~New shortcuts have no suffix text~@V\Explorer\NamingTemplates~ShortcutNameTemplate~S~%s.lnk~X
R~Interface~Disable open-with store prompt~Stops Look for app in Store prompt~@P\Explorer~NoNewAppAlert~D~1~X
R~Interface~Disable Edge desktop shortcut~Stops Edge shortcut creation~HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdate~CreateDesktopShortcutDefault~D~0~X
R~Interface~Disable setup nags~Hides finish setting up your device~@V\UserProfileEngagement~ScoobeSystemSettingEnabled~D~0~1
C~Interface~Classic right-click menu~Restores the full Windows 10 context menu~reg add "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /f /ve | Out-Null; Stop-Process -Name explorer -Force~reg delete "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}" /f | Out-Null; Stop-Process -Name explorer -Force~Test-Path 'HKCU:\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32'
R~Storage~Disable Storage Sense~Stops automatic cleanup~@V\StorageSense\Parameters\StoragePolicy~01~D~0~1
C~Storage~Disable NTFS last access~Fewer disk writes~fsutil behavior set disablelastaccess 1~fsutil behavior set disablelastaccess 2~(fsutil behavior query disablelastaccess) -match '= [13]'
C~Storage~Disable reserved storage~Frees about 7 GB of reserved space~DISM /Online /Set-ReservedStorageState /State:Disabled~DISM /Online /Set-ReservedStorageState /State:Enabled
S~DiagTrack~Connected User Experiences and Telemetry~2
S~dmwappushservice~WAP Push Message Routing~3
S~WerSvc~Windows Error Reporting~3
S~PcaSvc~Program Compatibility Assistant~2
S~SysMain~SysMain (Superfetch)~2
S~WSearch~Windows Search indexing~2
S~Fax~Fax~3
S~MapsBroker~Downloaded Maps Manager~2
S~RetailDemo~Retail Demo~3
S~XblAuthManager~Xbox Live Auth Manager~3
S~XblGameSave~Xbox Live Game Save~3
S~XboxNetApiSvc~Xbox Live Networking~3
S~XboxGipSvc~Xbox Accessory Management~3
S~lfsvc~Geolocation Service~3
S~WMPNetworkSvc~WMP Network Sharing~3
S~diagnosticshub.standardcollector.service~Diagnostics Hub Collector~3
S~icssvc~Mobile Hotspot Service~3
S~PhoneSvc~Phone Service~3
S~WpcMonSvc~Parental Controls~3
S~SCardSvr~Smart Card~3
S~stisvc~Windows Image Acquisition~3
S~wisvc~Windows Insider Service~3
S~TrkWks~Distributed Link Tracking Client~2
S~CDPSvc~Connected Devices Platform~2
S~SEMgrSvc~Payments and NFC Manager~3
S~DoSvc~Delivery Optimization~2
S~WalletService~Wallet Service~3
S~AJRouter~AllJoyn Router~3
S~CscService~Offline Files~3
S~SharedRealitySvc~Spatial Data Service~3
T~\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser
T~\Microsoft\Windows\Application Experience\ProgramDataUpdater
T~\Microsoft\Windows\Application Experience\StartupAppTask
T~\Microsoft\Windows\Application Experience\PcaPatchDbTask
T~\Microsoft\Windows\Customer Experience Improvement Program\Consolidator
T~\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip
T~\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask
T~\Microsoft\Windows\Autochk\Proxy
T~\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector
T~\Microsoft\Windows\DiskFootprint\Diagnostics
T~\Microsoft\Windows\Feedback\Siuf\DmClient
T~\Microsoft\Windows\Feedback\Siuf\DmClientOnScenarioDownload
T~\Microsoft\Windows\Windows Error Reporting\QueueReporting
T~\Microsoft\Windows\Maps\MapsUpdateTask
T~\Microsoft\Windows\Maps\MapsToastTask
T~\Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem
T~\Microsoft\Windows\Shell\FamilySafetyMonitor
T~\Microsoft\Windows\Shell\FamilySafetyRefreshTask
T~\Microsoft\Windows\NetTrace\GatherNetworkInfo
T~\Microsoft\Windows\WDI\ResolutionHost
R~Privacy~Pause auto-restart for updates~No forced reboot while you are signed in~@P\WindowsUpdate\AU~NoAutoRebootWithLoggedOnUsers~D~1~X
R~Privacy~Exclude drivers from Windows Update~Stops automatic driver replacement~@P\WindowsUpdate~ExcludeWUDriversInQualityUpdate~D~1~X
R~Privacy~Disable Find My Device~Turns off device location reporting~HKLM\SOFTWARE\Policies\Microsoft\FindMyDevice~AllowFindMyDevice~D~0~X
R~Privacy~Disable settings sync~Stops syncing settings to the cloud~@P\SettingSync~DisableSettingSync~D~2~X
R~Privacy~Lock settings sync off~Prevents sync being re-enabled~@P\SettingSync~DisableSettingSyncUserOverride~D~1~X
R~Privacy~Edge: hide first-run experience~Skips the Edge welcome flow~HKLM\SOFTWARE\Policies\Microsoft\Edge~HideFirstRunExperience~D~1~X
R~Privacy~Edge: disable personalization reporting~Stops browsing data personalization~HKLM\SOFTWARE\Policies\Microsoft\Edge~PersonalizationReportingEnabled~D~0~X
R~Privacy~Edge: disable sidebar~Removes the Edge sidebar~HKLM\SOFTWARE\Policies\Microsoft\Edge~HubsSidebarEnabled~D~0~X
R~Privacy~Disable inventory collector~Stops application inventory collection~@P\AppCompat~DisableInventory~D~1~X
R~Privacy~Disable Program Compatibility Assistant~Stops compat popups and tracking~@P\AppCompat~DisablePCA~D~1~X
R~Privacy~Disable Ink Workspace~Turns off Windows Ink Workspace~@P\WindowsInkWorkspace~AllowWindowsInkWorkspace~D~0~X
R~Privacy~Disable lock screen camera~Blocks the camera on the lock screen~@P\Personalization~NoLockScreenCamera~D~1~X
R~Performance~Disable folder type discovery~Faster Explorer folder opening~HKCU\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\Bags\AllFolders\Shell~FolderType~S~NotSpecified~X
R~Performance~Disable automatic maintenance~Stops scheduled maintenance wakeups~HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Schedule\Maintenance~MaintenanceDisabled~D~1~X
R~Performance~Disable Store auto-updates~Store apps update only when you choose~@P\WindowsStore~AutoDownload~D~2~X
R~Performance~Disable AutoPlay~No autoplay for removable media~@V\Policies\Explorer~NoDriveTypeAutoRun~D~255~X
R~Performance~Disable OneDrive sync~Policy: stops OneDrive file sync~@P\OneDrive~DisableFileSyncNGSC~D~1~X
R~Interface~Disable Snap Layouts flyout~Removes the maximize-button layout popup~@A~EnableSnapAssistFlyout~D~0~1
R~Interface~Disable Snap bar~Removes the drag-to-top snap bar~@A~EnableSnapBar~D~0~1
R~Interface~Hide Copilot button~Removes the taskbar Copilot button~@A~ShowCopilotButton~D~0~1
R~Interface~Show Desktop button~Adds the corner Show Desktop button~@A~TaskbarSd~D~1~0
R~Interface~Disable toast notifications~Turns off notification popups~@V\PushNotifications~ToastEnabled~D~0~1
R~Interface~Disable first sign-in animation~Faster first sign-in~HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System~EnableFirstLogonAnimation~D~0~X
R~Interface~Verbose logon messages~Shows detailed sign-in status~HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System~VerboseStatus~D~1~0
R~Interface~Show This PC on desktop~Adds the This PC icon~@V\Explorer\HideDesktopIcons\NewStartPanel~{20D04FE0-3AEA-1069-A2D8-08002B30309D}~D~0~1
R~Gaming~Enable Game Mode~Prioritizes the game you are playing~HKCU\Software\Microsoft\GameBar~AllowAutoGameMode~D~1~X
R~Gaming~Auto Game Mode~Turns Game Mode on automatically~HKCU\Software\Microsoft\GameBar~AutoGameModeEnabled~D~1~X
C~Network~Disable NetBIOS over TCP/IP~Stops legacy NetBIOS name resolution~Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Services\NetBT\Parameters\Interfaces' | ForEach-Object { Set-ItemProperty $_.PSPath -Name NetbiosOptions -Value 2 }~Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Services\NetBT\Parameters\Interfaces' | ForEach-Object { Set-ItemProperty $_.PSPath -Name NetbiosOptions -Value 0 }
S~TermService~Remote Desktop Services~3
S~SSDPSRV~SSDP Discovery~3
S~upnphost~UPnP Device Host~3
S~FDResPub~Function Discovery Resource Publication~3
S~fdPHost~Function Discovery Provider Host~3
S~lltdsvc~Link-Layer Topology Discovery Mapper~3
S~WebClient~WebClient (WebDAV)~3
S~PrintNotify~Printer Extensions and Notifications~3
S~WFDSConMgrSvc~Wi-Fi Direct Services Connection Manager~3
S~autotimesvc~Cellular Time~3
S~ALG~Application Layer Gateway~3
S~WinRM~Windows Remote Management~3
A~Debloat~Remove Bing News~Uninstalls the News app (reinstall via Store)~RemoveApp '*BingNews*'
A~Debloat~Remove Bing Weather~Uninstalls the Weather app~RemoveApp '*BingWeather*'
A~Debloat~Remove Solitaire Collection~Uninstalls Microsoft Solitaire~RemoveApp '*MicrosoftSolitaireCollection*'
A~Debloat~Remove Clipchamp~Uninstalls the video editor~RemoveApp '*Clipchamp*'
A~Debloat~Remove Get Help~Uninstalls the Get Help app~RemoveApp '*GetHelp*'
A~Debloat~Remove Tips~Uninstalls the Tips app~RemoveApp '*Getstarted*'
A~Debloat~Remove Feedback Hub~Uninstalls Feedback Hub~RemoveApp '*WindowsFeedbackHub*'
A~Debloat~Remove Mixed Reality Portal~Uninstalls Mixed Reality Portal~RemoveApp '*MixedReality.Portal*'
A~Debloat~Remove Skype~Uninstalls Skype~RemoveApp '*SkypeApp*'
A~Debloat~Remove People~Uninstalls the People app~RemoveApp '*Microsoft.People*'
A~Debloat~Remove Maps~Uninstalls Windows Maps~RemoveApp '*WindowsMaps*'
A~Debloat~Remove Phone Link~Uninstalls Phone Link~RemoveApp '*YourPhone*'
A~Debloat~Remove Power Automate~Uninstalls Power Automate Desktop~RemoveApp '*PowerAutomateDesktop*'
A~Debloat~Remove To Do~Uninstalls Microsoft To Do~RemoveApp '*Todos*'
A~Debloat~Remove Movies and TV~Uninstalls Movies and TV~RemoveApp '*ZuneVideo*'
A~Debloat~Uninstall OneDrive~Removes OneDrive from this PC~Stop-Process -Name OneDrive -Force -ErrorAction SilentlyContinue; $od="$env:SystemRoot\SysWOW64\OneDriveSetup.exe"; if(-not (Test-Path $od)){$od="$env:SystemRoot\System32\OneDriveSetup.exe"}; Start-Process $od '/uninstall' -Wait
A~Debloat~Remove Cortana~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*549981C3F5F10*'
A~Debloat~Remove Microsoft 365 app~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*MicrosoftOfficeHub*'
A~Debloat~Remove new Outlook~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*OutlookForWindows*'
A~Debloat~Remove Microsoft Teams (personal)~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*MSTeams*'; RemoveApp '*MicrosoftTeams*'
A~Debloat~Remove Dev Home~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*DevHome*'
A~Debloat~Remove Quick Assist~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*QuickAssist*'
A~Debloat~Remove Sticky Notes~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*MicrosoftStickyNotes*'
A~Debloat~Remove Alarms and Clock~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*WindowsAlarms*'
A~Debloat~Remove Sound Recorder~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*WindowsSoundRecorder*'
A~Debloat~Remove 3D Viewer~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*Microsoft3DViewer*'
A~Debloat~Remove Print 3D~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*Print3D*'
A~Debloat~Remove Mobile Plans~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*OneConnect*'
A~Debloat~Remove Messaging~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*Microsoft.Messaging*'
A~Debloat~Remove Wallet~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*Microsoft.Wallet*'
A~Debloat~Remove Xbox Console Companion~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*XboxApp*'
A~Debloat~Remove Bing Finance and Sports~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*BingFinance*'; RemoveApp '*BingSports*'
A~Debloat~Remove Spotify~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*SpotifyMusic*'
A~Debloat~Remove Netflix~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*Netflix*'
A~Debloat~Remove Disney+~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*Disney*'
A~Debloat~Remove TikTok~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*TikTok*'
A~Debloat~Remove Facebook, Instagram, Twitter, LinkedIn~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*Facebook*'; RemoveApp '*Instagram*'; RemoveApp '*Twitter*'; RemoveApp '*LinkedIn*'
A~Debloat~Remove Prime Video~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*AmazonVideo.PrimeVideo*'
A~Debloat~Remove Candy Crush games~Uninstalls it for all users and blocks it for new accounts~RemoveApp '*CandyCrush*'
R~Debloat~Disable Teams chat auto-install~Stops Windows installing the Teams chat app~HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Communications~ConfigureChatAutoInstall~D~0~X
R~Debloat~Block Store app suggestions~Stops promoted apps reappearing (soft landing)~@P\CloudContent~DisableSoftLanding~D~1~X
R~Debloat~Disable cloud optimized content~No cloud-delivered promo content~@P\CloudContent~DisableCloudOptimizedContent~D~1~X
R~Debloat~Disable third-party suggestions~No suggestions from other publishers~@P\CloudContent~DisableThirdPartySuggestions~D~1~X
R~Debloat~Disable Spotlight on desktop~Removes the Learn about this picture icon~@U\CloudContent~DisableSpotlightCollectionOnDesktop~D~1~X
R~Debloat~Disable Phone Link~Turns off phone-to-PC linking~@P\System~EnableMmx~D~0~X
R~Debloat~Hide OneDrive in Explorer~Removes OneDrive from the navigation pane~HKLM\SOFTWARE\Classes\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}~System.IsPinnedToNameSpaceTree~D~0~1
R~Debloat~Hide Gallery in Explorer~Removes Gallery from the navigation pane~HKCU\Software\Classes\CLSID\{e88865ea-0e1c-4e20-9aa6-edcd0212c87c}~System.IsPinnedToNameSpaceTree~D~0~X
R~Debloat~Edge: disable Collections~Removes the Collections feature~HKLM\SOFTWARE\Policies\Microsoft\Edge~EdgeCollectionsEnabled~D~0~X
R~Debloat~Edge: disable Rewards~Hides Microsoft Rewards in Edge~HKLM\SOFTWARE\Policies\Microsoft\Edge~ShowMicrosoftRewards~D~0~X
R~Debloat~Edge: disable promotional tabs~Stops promo tabs opening~HKLM\SOFTWARE\Policies\Microsoft\Edge~PromotionalTabsEnabled~D~0~X
R~Debloat~Edge: disable recommendations~Hides recommendations and offers~HKLM\SOFTWARE\Policies\Microsoft\Edge~ShowRecommendationsEnabled~D~0~X
R~Debloat~Edge: disable Follow creators~Removes the Follow feature~HKLM\SOFTWARE\Policies\Microsoft\Edge~EdgeFollowEnabled~D~0~X
R~Debloat~Edge: disable default browser nag~Stops the Make Edge default prompt~HKLM\SOFTWARE\Policies\Microsoft\Edge~DefaultBrowserSettingEnabled~D~0~X
R~Debloat~Edge: disable new tab news~Clean new tab page without news feed~HKLM\SOFTWARE\Policies\Microsoft\Edge~NewTabPageContentEnabled~D~0~X
C~Debloat~Remove Windows Media Player (legacy)~Turns off the optional Windows feature (reversible)~Disable-WindowsOptionalFeature -Online -FeatureName WindowsMediaPlayer -NoRestart | Out-Null~Enable-WindowsOptionalFeature -Online -FeatureName WindowsMediaPlayer -NoRestart | Out-Null
C~Debloat~Remove XPS Services~Turns off the optional Windows feature (reversible)~Disable-WindowsOptionalFeature -Online -FeatureName Printing-XPSServices-Features -NoRestart | Out-Null~Enable-WindowsOptionalFeature -Online -FeatureName Printing-XPSServices-Features -NoRestart | Out-Null
C~Debloat~Remove Work Folders client~Turns off the optional Windows feature (reversible)~Disable-WindowsOptionalFeature -Online -FeatureName WorkFolders-Client -NoRestart | Out-Null~Enable-WindowsOptionalFeature -Online -FeatureName WorkFolders-Client -NoRestart | Out-Null
C~Debloat~Remove PowerShell 2.0~Turns off the optional Windows feature (reversible)~Disable-WindowsOptionalFeature -Online -FeatureName MicrosoftWindowsPowerShellV2Root -NoRestart | Out-Null~Enable-WindowsOptionalFeature -Online -FeatureName MicrosoftWindowsPowerShellV2Root -NoRestart | Out-Null
C~Debloat~Remove Internet Explorer mode~Turns off the optional Windows feature (reversible)~Disable-WindowsOptionalFeature -Online -FeatureName Internet-Explorer-Optional-amd64 -NoRestart | Out-Null~Enable-WindowsOptionalFeature -Online -FeatureName Internet-Explorer-Optional-amd64 -NoRestart | Out-Null
C~Debloat~Remove SMB 1.0 protocol~Turns off the optional Windows feature (reversible)~Disable-WindowsOptionalFeature -Online -FeatureName SMB1Protocol -NoRestart | Out-Null~Enable-WindowsOptionalFeature -Online -FeatureName SMB1Protocol -NoRestart | Out-Null
C~Debloat~Remove Recall feature~Turns off the optional Windows feature (reversible)~Disable-WindowsOptionalFeature -Online -FeatureName Recall -NoRestart | Out-Null~Enable-WindowsOptionalFeature -Online -FeatureName Recall -NoRestart | Out-Null
S~edgeupdate~Microsoft Edge Update (stops Edge updates)~2~Debloat
S~edgeupdatem~Microsoft Edge Update, on demand~3~Debloat
S~MicrosoftEdgeElevationService~Edge Elevation Service~3~Debloat
S~wercplsupport~Problem Reports Control Panel Support~3~Debloat
S~diagsvc~Diagnostic Execution Service~3~Debloat
S~WdiServiceHost~Diagnostic Service Host~3~Debloat
S~WdiSystemHost~Diagnostic System Host~3~Debloat
S~TroubleshootingSvc~Recommended Troubleshooting Service~3~Debloat
T~\MicrosoftEdgeUpdateTaskMachineCore~Debloat
T~\MicrosoftEdgeUpdateTaskMachineUA~Debloat
T~\Microsoft\Office\OfficeTelemetryAgentLogOn2016~Debloat
T~\Microsoft\Office\OfficeTelemetryAgentFallBack2016~Debloat
T~\Microsoft\Windows\PI\Sqm-Tasks~Debloat
T~\Microsoft\XblGameSave\XblGameSaveTask~Debloat
T~\Microsoft\Windows\Speech\SpeechModelDownloadTask~Debloat
T~\Microsoft\Windows\Location\Notifications~Debloat
A~Cleanup~Clear temp files~Deletes user and system temp files~Remove-Item "$env:TEMP\*","$env:SystemRoot\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
A~Cleanup~Flush DNS cache~Clears the DNS resolver cache~ipconfig /flushdns | Out-Null
A~Cleanup~Clear Windows Update cache~Removes downloaded update files~Stop-Service wuauserv,bits -Force; Remove-Item "$env:SystemRoot\SoftwareDistribution\Download\*" -Recurse -Force -ErrorAction SilentlyContinue; Start-Service wuauserv,bits
A~Cleanup~Empty Recycle Bin~Permanently deletes recycled files~Clear-RecycleBin -Force -ErrorAction SilentlyContinue
A~Cleanup~Clear thumbnail cache~Rebuilds thumbnails on demand~Remove-Item "$env:LOCALAPPDATA\Microsoft\Windows\Explorer\thumbcache_*.db" -Force -ErrorAction SilentlyContinue
A~Cleanup~Clear prefetch folder~Deletes Prefetch data~Remove-Item "$env:SystemRoot\Prefetch\*" -Force -ErrorAction SilentlyContinue
A~Cleanup~Clean component store~DISM component cleanup (takes a while)~DISM /Online /Cleanup-Image /StartComponentCleanup | Out-Null
A~Cleanup~Clear event logs~Empties all Windows event logs~$ErrorActionPreference='Continue'; wevtutil el | ForEach-Object { wevtutil cl $_ 2>$null }
A~Cleanup~Reset Winsock~Repairs network stack (reboot advised)~netsh winsock reset | Out-Null
A~Cleanup~Reset TCP/IP~Resets the IP stack (reboot advised)~netsh int ip reset | Out-Null
A~Cleanup~Retrim SSD~Runs TRIM on the system drive~Optimize-Volume -DriveLetter ($env:SystemDrive).Substring(0,1) -ReTrim
R~Performance~Honor timer resolution requests~Apps keep their own timer resolution (Windows 11)~@C\Session Manager\kernel~GlobalTimerResolutionRequests~D~1~X
C~Performance~Disable dynamic tick~Steadier timer, needs a restart~bcdedit /set disabledynamictick yes | Out-Null~bcdedit /deletevalue disabledynamictick | Out-Null
C~Performance~Disable HPET device~Turns off the high precision event timer device, needs a restart~Get-PnpDevice | Where-Object { $_.HardwareID -contains 'ACPI\PNP0103' } | Disable-PnpDevice -Confirm:$false~Get-PnpDevice | Where-Object { $_.HardwareID -contains 'ACPI\PNP0103' } | Enable-PnpDevice -Confirm:$false
C~Performance~Merge service host processes~Fewer svchost processes on PCs with plenty of RAM, needs a restart~$kb=[int][Math]::Min(2147483647,(Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1KB); Set-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control' -Name SvcHostSplitThresholdInKB -Value $kb -Type DWord~Remove-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control' -Name SvcHostSplitThresholdInKB -ErrorAction SilentlyContinue~(Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control' -ErrorAction SilentlyContinue).SvcHostSplitThresholdInKB -gt 3670016
C~Performance~Faster boot menu~Boot menu timeout 3 seconds~bcdedit /timeout 3 | Out-Null~bcdedit /timeout 30 | Out-Null
C~Performance~Disable boot animation~Skips the boot logo animation~bcdedit /set bootux disabled | Out-Null~bcdedit /set bootux standard | Out-Null
C~Storage~Disable 8.3 file names~Stops creating short DOS file names~fsutil behavior set disable8dot3 1 | Out-Null~fsutil behavior set disable8dot3 2 | Out-Null
C~Storage~Increase NTFS memory~Larger NTFS paged pool for big drives~fsutil behavior set memoryusage 2 | Out-Null~fsutil behavior set memoryusage 1 | Out-Null
C~Power~High Performance plan~Switches to the built-in High Performance plan~powercfg -setactive SCHEME_MIN | Out-Null~powercfg -setactive SCHEME_BALANCED | Out-Null~(powercfg /getactivescheme) -match '8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c'
C~Power~Custom gaming power plan~Creates and activates a plan named Obsidian Gaming~$g='6f1d2b0a-4a3e-4c1d-9a55-0b7f9e0d1c01'; powercfg -duplicatescheme 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c $g | Out-Null; powercfg -changename $g 'Obsidian Gaming' | Out-Null; foreach($f in '-setacvalueindex','-setdcvalueindex'){ powercfg $f $g SUB_PROCESSOR PROCTHROTTLEMIN 100; powercfg $f $g SUB_PROCESSOR PROCTHROTTLEMAX 100; powercfg $f $g SUB_PROCESSOR CPMINCORES 100; powercfg $f $g 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226 0; powercfg $f $g SUB_PCIEXPRESS ASPM 0 }; powercfg -setactive $g~powercfg -setactive SCHEME_BALANCED | Out-Null; powercfg -delete 6f1d2b0a-4a3e-4c1d-9a55-0b7f9e0d1c01 | Out-Null~(powercfg /getactivescheme) -match '6f1d2b0a-4a3e-4c1d-9a55-0b7f9e0d1c01'
C~Power~Never turn off display on AC~Monitor timeout off while plugged in~powercfg /change monitor-timeout-ac 0~powercfg /change monitor-timeout-ac 10
C~Power~Never sleep on AC~Sleep timeout off while plugged in~powercfg /change standby-timeout-ac 0~powercfg /change standby-timeout-ac 30
C~Power~Disable USB device power saving~Windows may no longer power off USB devices~Get-CimInstance -Namespace root\wmi -ClassName MSPower_DeviceEnable | Where-Object { $_.InstanceName -like 'USB\*' } | ForEach-Object { Set-CimInstance -InputObject $_ -Property @{Enable=$false} -ErrorAction SilentlyContinue }~Get-CimInstance -Namespace root\wmi -ClassName MSPower_DeviceEnable | Where-Object { $_.InstanceName -like 'USB\*' } | ForEach-Object { Set-CimInstance -InputObject $_ -Property @{Enable=$true} -ErrorAction SilentlyContinue }
C~Power~Disable HID device power saving~Keyboards and mice stay powered~Get-CimInstance -Namespace root\wmi -ClassName MSPower_DeviceEnable | Where-Object { $_.InstanceName -like 'HID\*' } | ForEach-Object { Set-CimInstance -InputObject $_ -Property @{Enable=$false} -ErrorAction SilentlyContinue }~Get-CimInstance -Namespace root\wmi -ClassName MSPower_DeviceEnable | Where-Object { $_.InstanceName -like 'HID\*' } | ForEach-Object { Set-CimInstance -InputObject $_ -Property @{Enable=$true} -ErrorAction SilentlyContinue }
R~Gaming~Disable Windows key shortcuts~Win key combos stop interrupting games~@V\Policies\Explorer~NoWinKeys~D~1~X
R~Interface~Disable touch visual feedback~No circles on touch screens~HKCU\Control Panel\Cursors~ContactVisualization~D~0~1
R~Interface~Disable gesture visual feedback~No gesture indicators~HKCU\Control Panel\Cursors~GestureVisualization~D~0~31
R~Graphics~Increase GPU timeout (TDR delay)~Fewer driver timeouts under heavy load~HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers~TdrDelay~D~10~X
R~Graphics~Increase GPU DDI timeout~Longer display driver call timeout~HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers~TdrDdiDelay~D~10~X
C~AMD~AMD: disable ULPS~Keeps the second GPU state awake (AMD cards only)~$b='HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}'; Get-ChildItem $b -ErrorAction SilentlyContinue | Where-Object { $_.PSChildName -match '^\d{4}$' -and ((Get-ItemProperty $_.PSPath -ErrorAction SilentlyContinue).ProviderName -match 'AMD|Advanced Micro') } | ForEach-Object { Set-ItemProperty $_.PSPath -Name EnableUlps -Value 0 -Type DWord }~$b='HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}'; Get-ChildItem $b -ErrorAction SilentlyContinue | Where-Object { $_.PSChildName -match '^\d{4}$' -and ((Get-ItemProperty $_.PSPath -ErrorAction SilentlyContinue).ProviderName -match 'AMD|Advanced Micro') } | ForEach-Object { Set-ItemProperty $_.PSPath -Name EnableUlps -Value 1 -Type DWord }
C~NVIDIA~NVIDIA: disable telemetry tasks~Turns off the NVIDIA reporting scheduled tasks~Get-ScheduledTask | Where-Object { $_.TaskName -like 'NvTm*' -or $_.TaskName -like 'NvDriverUpdateCheck*' } | Disable-ScheduledTask | Out-Null~Get-ScheduledTask | Where-Object { $_.TaskName -like 'NvTm*' -or $_.TaskName -like 'NvDriverUpdateCheck*' } | Enable-ScheduledTask | Out-Null
S~NvTelemetryContainer~NVIDIA Telemetry Container~2~NVIDIA
R~Audio~Disable audio ducking~Windows stops lowering other sounds during calls~HKCU\Software\Microsoft\Multimedia\Audio~UserDuckingPreference~D~3~X
R~Audio~Disable startup sound~No sound at sign-in~HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Authentication\LogonUI\BootAnimation~DisableStartupSound~D~1~0
R~Audio~Disable system beep~Silences the PC speaker beep~HKCU\Control Panel\Sound~Beep~S~no~yes
C~Audio~Disable audio device power saving~Keeps HD audio devices powered~Get-CimInstance -Namespace root\wmi -ClassName MSPower_DeviceEnable | Where-Object { $_.InstanceName -like 'HDAUDIO\*' } | ForEach-Object { Set-CimInstance -InputObject $_ -Property @{Enable=$false} -ErrorAction SilentlyContinue }~Get-CimInstance -Namespace root\wmi -ClassName MSPower_DeviceEnable | Where-Object { $_.InstanceName -like 'HDAUDIO\*' } | ForEach-Object { Set-CimInstance -InputObject $_ -Property @{Enable=$true} -ErrorAction SilentlyContinue }
A~Audio~Restart audio services~Fixes crackling or stuck audio without a reboot~Restart-Service AudioEndpointBuilder -Force
C~Network~Disable large send offload (LSO)~Lower latency on some adapters~Get-NetAdapter -Physical | ForEach-Object { Disable-NetAdapterLso -Name $_.Name -ErrorAction SilentlyContinue }~Get-NetAdapter -Physical | ForEach-Object { Enable-NetAdapterLso -Name $_.Name -ErrorAction SilentlyContinue }
C~Network~Disable receive segment coalescing (RSC)~Packets are handed over sooner~Get-NetAdapter -Physical | ForEach-Object { Disable-NetAdapterRsc -Name $_.Name -ErrorAction SilentlyContinue }~Get-NetAdapter -Physical | ForEach-Object { Enable-NetAdapterRsc -Name $_.Name -ErrorAction SilentlyContinue }
C~Network~Disable Energy Efficient Ethernet~Stops the link sleeping between packets~Get-NetAdapter -Physical | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -RegistryKeyword '*EEE' -RegistryValue 0 -ErrorAction SilentlyContinue }~Get-NetAdapter -Physical | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -RegistryKeyword '*EEE' -RegistryValue 1 -ErrorAction SilentlyContinue }
C~Network~Disable Green Ethernet~Realtek power saving off~Get-NetAdapter -Physical | ForEach-Object { foreach($k in 'EnableGreenEthernet','GreenEthernet'){ Set-NetAdapterAdvancedProperty -Name $_.Name -RegistryKeyword $k -RegistryValue 0 -ErrorAction SilentlyContinue } }~Get-NetAdapter -Physical | ForEach-Object { foreach($k in 'EnableGreenEthernet','GreenEthernet'){ Set-NetAdapterAdvancedProperty -Name $_.Name -RegistryKeyword $k -RegistryValue 1 -ErrorAction SilentlyContinue } }
C~Network~Disable interrupt moderation~Lower latency, slightly higher CPU use~Get-NetAdapter -Physical | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -RegistryKeyword '*InterruptModeration' -RegistryValue 0 -ErrorAction SilentlyContinue }~Get-NetAdapter -Physical | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -RegistryKeyword '*InterruptModeration' -RegistryValue 1 -ErrorAction SilentlyContinue }
C~Network~Disable flow control~Stops pause frames slowing traffic~Get-NetAdapter -Physical | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -RegistryKeyword '*FlowControl' -RegistryValue 0 -ErrorAction SilentlyContinue }~Get-NetAdapter -Physical | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -RegistryKeyword '*FlowControl' -RegistryValue 3 -ErrorAction SilentlyContinue }
C~Network~TCP congestion: CTCP~Compound TCP for the internet template~netsh int tcp set supplemental template=internet congestionprovider=ctcp | Out-Null~netsh int tcp set supplemental template=internet congestionprovider=cubic | Out-Null
C~Network~Remove QoS Packet Scheduler binding~Unbinds the scheduler from adapters~Disable-NetAdapterBinding -Name '*' -ComponentID ms_pacer -ErrorAction SilentlyContinue~Enable-NetAdapterBinding -Name '*' -ComponentID ms_pacer -ErrorAction SilentlyContinue
C~Network~Encrypted DNS (Cloudflare DoH)~DNS over HTTPS for 1.1.1.1 and 1.0.0.1~foreach($s in '1.1.1.1','1.0.0.1'){ Add-DnsClientDohServerAddress -ServerAddress $s -DohTemplate 'https://cloudflare-dns.com/dns-query' -AllowFallbackToUdp $true -AutoUpgrade $true -ErrorAction SilentlyContinue }~foreach($s in '1.1.1.1','1.0.0.1'){ Remove-DnsClientDohServerAddress -ServerAddress $s -ErrorAction SilentlyContinue }~[bool](Get-DnsClientDohServerAddress -ServerAddress 1.1.1.1 -ErrorAction SilentlyContinue | Where-Object { $_.DohTemplate -like '*cloudflare*' })
R~Network~Prefer IPv4 over IPv6~Uses IPv4 first without removing IPv6~HKLM\SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters~DisabledComponents~D~32~X
R~Network~DNS: skip negative caching~Failed lookups are not remembered~HKLM\SYSTEM\CurrentControlSet\Services\Dnscache\Parameters~MaxNegativeCacheTtl~D~0~X
A~Network~Restart network adapters~Reconnects all physical adapters~Get-NetAdapter -Physical | Restart-NetAdapter
R~Browsers~Chrome: disable background mode~Chrome stops running after you close it~HKLM\SOFTWARE\Policies\Google\Chrome~BackgroundModeEnabled~D~0~X
R~Browsers~Chrome: disable startup boost~No preloading at sign-in~HKLM\SOFTWARE\Policies\Google\Chrome~StartupBoostEnabled~D~0~X
R~Browsers~Chrome: disable usage metrics~Stops usage reporting~HKLM\SOFTWARE\Policies\Google\Chrome~MetricsReportingEnabled~D~0~X
R~Browsers~Chrome: disable promotional tabs~No promo tabs~HKLM\SOFTWARE\Policies\Google\Chrome~PromotionalTabsEnabled~D~0~X
R~Browsers~Chrome: disable shopping list~Removes price tracking~HKLM\SOFTWARE\Policies\Google\Chrome~ShoppingListEnabled~D~0~X
R~Browsers~Chrome: disable URL data collection~No anonymized URL collection~HKLM\SOFTWARE\Policies\Google\Chrome~UrlKeyedAnonymizedDataCollectionEnabled~D~0~X
R~Browsers~Chrome: enable Memory Saver~Inactive tabs free their memory~HKLM\SOFTWARE\Policies\Google\Chrome~HighEfficiencyModeEnabled~D~1~X
R~Browsers~Brave: disable Rewards~Removes Brave Rewards~HKLM\SOFTWARE\Policies\BraveSoftware\Brave~BraveRewardsDisabled~D~1~X
R~Browsers~Brave: disable Wallet~Removes Brave Wallet~HKLM\SOFTWARE\Policies\BraveSoftware\Brave~BraveWalletDisabled~D~1~X
R~Browsers~Brave: disable VPN~Removes Brave VPN~HKLM\SOFTWARE\Policies\BraveSoftware\Brave~BraveVPNDisabled~D~1~X
R~Browsers~Brave: disable Leo AI chat~Removes the AI chat feature~HKLM\SOFTWARE\Policies\BraveSoftware\Brave~BraveAIChatEnabled~D~0~X
R~Browsers~Brave: disable usage metrics~Stops usage reporting~HKLM\SOFTWARE\Policies\BraveSoftware\Brave~MetricsReportingEnabled~D~0~X
R~Browsers~Brave: disable background mode~Brave stops running after you close it~HKLM\SOFTWARE\Policies\BraveSoftware\Brave~BackgroundModeEnabled~D~0~X
R~Browsers~Edge: disable sync~Stops Edge syncing browsing data~HKLM\SOFTWARE\Policies\Microsoft\Edge~SyncDisabled~D~1~X
R~Browsers~Firefox: disable telemetry~Stops Firefox telemetry~HKLM\SOFTWARE\Policies\Mozilla\Firefox~DisableTelemetry~D~1~X
R~Browsers~Firefox: disable studies~Stops experiments~HKLM\SOFTWARE\Policies\Mozilla\Firefox~DisableFirefoxStudies~D~1~X
R~Browsers~Firefox: disable Pocket~Removes Pocket~HKLM\SOFTWARE\Policies\Mozilla\Firefox~DisablePocket~D~1~X
A~Graphics~Clear DirectX shader cache~Rebuilt on the next game launch~Remove-Item "$env:LOCALAPPDATA\D3DSCache\*" -Recurse -Force -ErrorAction SilentlyContinue
A~NVIDIA~Clear NVIDIA cache~Deletes DX, GL and compute caches~Remove-Item "$env:LOCALAPPDATA\NVIDIA\DXCache\*","$env:LOCALAPPDATA\NVIDIA\GLCache\*","$env:LOCALAPPDATA\NVIDIA\ComputeCache\*","$env:ProgramData\NVIDIA Corporation\NV_Cache\*" -Recurse -Force -ErrorAction SilentlyContinue
A~AMD~Clear AMD cache~Deletes DX, GL and Vulkan caches~Remove-Item "$env:LOCALAPPDATA\AMD\DxCache\*","$env:LOCALAPPDATA\AMD\DxcCache\*","$env:LOCALAPPDATA\AMD\GLCache\*","$env:LOCALAPPDATA\AMD\VkCache\*" -Recurse -Force -ErrorAction SilentlyContinue
A~Cleanup~Clear Windows logs~Removes CBS, DISM and setup logs~Remove-Item "$env:SystemRoot\Logs\CBS\*.log","$env:SystemRoot\Logs\DISM\*.log","$env:SystemRoot\Panther\*.log" -Force -ErrorAction SilentlyContinue
A~Cleanup~Clear error reports~Removes Windows Error Reporting files~Remove-Item "$env:ProgramData\Microsoft\Windows\WER\*" -Recurse -Force -ErrorAction SilentlyContinue
A~Cleanup~Clear crash dumps~Removes minidumps and memory dumps~Remove-Item "$env:SystemRoot\Minidump\*","$env:SystemRoot\MEMORY.DMP","$env:LOCALAPPDATA\CrashDumps\*" -Recurse -Force -ErrorAction SilentlyContinue
A~Cleanup~Clear Delivery Optimization cache~Removes cached update pieces~Delete-DeliveryOptimizationCache -Force -ErrorAction SilentlyContinue
A~Cleanup~Clear Chrome cache~Close Chrome first~foreach($f in 'Cache','Code Cache','GPUCache'){ Remove-Item "$env:LOCALAPPDATA\Google\Chrome\User Data\Default\$f\*" -Recurse -Force -ErrorAction SilentlyContinue }
A~Cleanup~Clear Edge cache~Close Edge first~foreach($f in 'Cache','Code Cache','GPUCache'){ Remove-Item "$env:LOCALAPPDATA\Microsoft\Edge\User Data\Default\$f\*" -Recurse -Force -ErrorAction SilentlyContinue }
A~Cleanup~Clear Brave cache~Close Brave first~foreach($f in 'Cache','Code Cache','GPUCache'){ Remove-Item "$env:LOCALAPPDATA\BraveSoftware\Brave-Browser\User Data\Default\$f\*" -Recurse -Force -ErrorAction SilentlyContinue }
A~Cleanup~Clear Firefox cache~Close Firefox first~Get-ChildItem "$env:LOCALAPPDATA\Mozilla\Firefox\Profiles" -Directory -ErrorAction SilentlyContinue | ForEach-Object { Remove-Item "$($_.FullName)\cache2\*" -Recurse -Force -ErrorAction SilentlyContinue }
A~Cleanup~Clear Discord cache~Close Discord first~foreach($f in 'Cache','Code Cache','GPUCache'){ Remove-Item "$env:APPDATA\discord\$f\*" -Recurse -Force -ErrorAction SilentlyContinue }
A~Cleanup~Clear Steam web cache~Close Steam first~Remove-Item "$env:LOCALAPPDATA\Steam\htmlcache\*" -Recurse -Force -ErrorAction SilentlyContinue
A~Cleanup~Clear Epic Games web cache~Close the launcher first~Remove-Item "$env:LOCALAPPDATA\EpicGamesLauncher\Saved\webcache*\*" -Recurse -Force -ErrorAction SilentlyContinue
A~Cleanup~Clear Spotify cache~Close Spotify first~Remove-Item "$env:LOCALAPPDATA\Spotify\Storage\*","$env:LOCALAPPDATA\Spotify\Data\*" -Recurse -Force -ErrorAction SilentlyContinue
A~Cleanup~Clear recent files list~Empties the Recent folder~Remove-Item "$env:APPDATA\Microsoft\Windows\Recent\*" -Recurse -Force -ErrorAction SilentlyContinue
A~Cleanup~Clear icon cache~Icons are rebuilt after a restart~Remove-Item "$env:LOCALAPPDATA\IconCache.db","$env:LOCALAPPDATA\Microsoft\Windows\Explorer\iconcache_*.db" -Force -ErrorAction SilentlyContinue
A~Backup~Back up registry keys~Exports the keys this app changes to .reg files~$d="$AppDir\Backups"; New-Item $d -ItemType Directory -Force | Out-Null; $st=Get-Date -Format yyyyMMdd-HHmmss; $k=@('HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer','HKCU\Control Panel','HKCU\System\GameConfigStore','HKLM\SOFTWARE\Policies','HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers','HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl','HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management'); $i=0; foreach($x in $k){ $i++; reg export $x "$d\registry-$st-$i.reg" /y | Out-Null }; "Saved $i registry exports to $d"
A~Backup~Back up power plans~Exports every power plan as a .pow file~$d="$AppDir\Backups"; New-Item $d -ItemType Directory -Force | Out-Null; $st=Get-Date -Format yyyyMMdd-HHmmss; $n=0; foreach($ln in (powercfg /list)){ $m=[regex]::Match($ln,'[0-9a-fA-F]{8}(?:-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}'); if($m.Success){ powercfg /export "$d\plan-$st-$($m.Value).pow" $m.Value | Out-Null; $n++ } }; "Saved $n power plans to $d"
A~Backup~Back up network settings~Saves the netsh configuration and adapter details~$d="$AppDir\Backups"; New-Item $d -ItemType Directory -Force | Out-Null; $st=Get-Date -Format yyyyMMdd-HHmmss; netsh dump | Out-File "$d\network-$st.txt"; Get-NetAdapter | Format-List * | Out-File "$d\adapters-$st.txt"; Get-NetAdapterAdvancedProperty | Format-Table -AutoSize | Out-File "$d\adapter-properties-$st.txt" -Width 250; "Saved network settings to $d"
A~Backup~Back up GPU driver settings~Exports NVIDIA and AMD registry settings if present~$d="$AppDir\Backups"; New-Item $d -ItemType Directory -Force | Out-Null; $st=Get-Date -Format yyyyMMdd-HHmmss; $n=0; foreach($x in 'HKCU\Software\NVIDIA Corporation','HKLM\SOFTWARE\NVIDIA Corporation','HKCU\Software\AMD','HKLM\SOFTWARE\AMD'){ if(Test-Path ('Registry::'+$x)){ $n++; reg export $x "$d\gpu-$st-$n.reg" /y | Out-Null } }; if($n){ "Saved $n GPU settings exports to $d" }else{ 'No NVIDIA or AMD settings found.' }
A~Backup~Restore default power plans~Resets every plan (custom plans are removed)~if([Windows.MessageBox]::Show('This resets all power plans to Windows defaults and removes custom plans. Continue?','Obsidian Optimizer','YesNo','Warning') -eq 'Yes'){ powercfg -restoredefaultschemes | Out-Null; 'Power plans were reset to the Windows defaults.' }else{ 'Cancelled.' }
A~Backup~Restore default network settings~Resets TCP/IP, Winsock and TCP globals, restart advised~netsh int ip reset | Out-Null; netsh winsock reset | Out-Null; netsh int tcp set global autotuninglevel=normal rss=enabled ecncapability=disabled | Out-Null; ipconfig /flushdns | Out-Null; 'Network settings were reset. Restart Windows to finish.'
A~Backup~Restore default GPU timeouts~Removes the TDR delay overrides~Remove-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' -Name TdrDelay,TdrDdiDelay -ErrorAction SilentlyContinue; 'GPU timeout settings were restored to defaults.'
A~Backup~Restore default USB power settings~Lets Windows manage USB power again~Get-CimInstance -Namespace root\wmi -ClassName MSPower_DeviceEnable | Where-Object { $_.InstanceName -like 'USB\*' } | ForEach-Object { Set-CimInstance -InputObject $_ -Property @{Enable=$true} -ErrorAction SilentlyContinue }; 'USB power management was restored.'
A~Backup~Undo ALL tweaks made by this app~Reverts every applied toggle, switches Turbo off and restores boosted games~if([Windows.MessageBox]::Show('Revert every tweak this app has applied?','Obsidian Optimizer','YesNo','Warning') -eq 'Yes'){ Undo-All }else{ 'Cancelled.' }
A~Backup~Show optimization history~Lists saved tweaks and the recent log~$p=@(Get-Profile); "Saved tweaks ($($p.Count)):`n"+($p -join "`n")+"`n`nRecent log:`n"+((Get-Content $LogFile -Tail 40 -ErrorAction SilentlyContinue) -join "`n")
A~Tools~Ping and jitter test~Latency, jitter and loss to 1.1.1.1 and 8.8.8.8~$r=@(); foreach($h in '1.1.1.1','8.8.8.8'){ $p=@(Test-Connection $h -Count 12 -ErrorAction SilentlyContinue | ForEach-Object { $_.ResponseTime }); if($p.Count){ $a=($p | Measure-Object -Average -Minimum -Maximum); $d=@(); for($i=1;$i -lt $p.Count;$i++){ $d+=[Math]::Abs($p[$i]-$p[$i-1]) }; $j=0; if($d.Count){ $j=($d | Measure-Object -Average).Average }; $r+=("{0} : avg {1:N1} ms, min {2} ms, max {3} ms, jitter {4:N1} ms, loss {5}%" -f $h,$a.Average,$a.Minimum,$a.Maximum,$j,[Math]::Round((12-$p.Count)/12*100)) }else{ $r+="$h : no reply" } }; $r -join "`n" 
A~Tools~Packet loss test~30 pings to 1.1.1.1~$p=@(Test-Connection 1.1.1.1 -Count 30 -ErrorAction SilentlyContinue); "Sent 30, received $($p.Count), packet loss $([Math]::Round((30-$p.Count)/30*100,1))%" 
A~Tools~DNS benchmark~Compares your DNS with Cloudflare, Google, Quad9 and OpenDNS~$names='www.google.com','www.microsoft.com','www.amazon.com','www.wikipedia.org','www.cloudflare.com'; $srv=@{'System default'=$null;'Cloudflare 1.1.1.1'='1.1.1.1';'Google 8.8.8.8'='8.8.8.8';'Quad9 9.9.9.9'='9.9.9.9';'OpenDNS'='208.67.222.222'}; $res=foreach($k in $srv.Keys){ $ms=@(); foreach($n in $names){ $t=Measure-Command { try{ if($srv[$k]){ Resolve-DnsName $n -Server $srv[$k] -DnsOnly -NoHostsFile -ErrorAction Stop | Out-Null }else{ Resolve-DnsName $n -DnsOnly -NoHostsFile -ErrorAction Stop | Out-Null } }catch{} }; $ms+=$t.TotalMilliseconds }; [pscustomobject]@{Resolver=$k;'Avg ms'=[Math]::Round(($ms | Measure-Object -Average).Average,1)} }; ($res | Sort-Object 'Avg ms' | Format-Table -AutoSize | Out-String)+"`nLower is faster. Caching on your router can make the first result look better than it is." 
A~Tools~Traceroute to 1.1.1.1~Shows each hop and its latency~tracert -d -h 20 -w 800 1.1.1.1 | Out-String
A~Tools~Network adapter link speed~Link speed and media type of each adapter~Get-NetAdapter -Physical | Select-Object Name,Status,LinkSpeed,MediaType | Format-Table -AutoSize | Out-String
A~Tools~Wi-Fi signal and link~Signal strength, channel and speed~netsh wlan show interfaces | Out-String
A~Tools~Network diagnostics~Checks internet, DNS and HTTPS reachability~$a=Test-NetConnection 1.1.1.1 -InformationLevel Detailed -WarningAction SilentlyContinue | Out-String; $b=Test-NetConnection www.microsoft.com -Port 443 -WarningAction SilentlyContinue | Select-Object ComputerName,RemoteAddress,TcpTestSucceeded | Format-List | Out-String; $a+$b
A~Tools~Hardware information~CPU, board, BIOS, GPU, RAM and disks~$c=Get-CimInstance Win32_Processor | Select-Object -First 1; $b=Get-CimInstance Win32_BaseBoard; $g=Get-CimInstance Win32_VideoController | ForEach-Object { "$($_.Name) (driver $($_.DriverVersion))" }; $m=[Math]::Round((Get-CimInstance Win32_PhysicalMemory | Measure-Object Capacity -Sum).Sum/1GB); $d=Get-PhysicalDisk | ForEach-Object { "$($_.FriendlyName) - $($_.MediaType) - $([Math]::Round($_.Size/1GB)) GB" }; "CPU: $($c.Name)`nCores/threads: $($c.NumberOfCores)/$($c.NumberOfLogicalProcessors)`nMotherboard: $($b.Manufacturer) $($b.Product)`nBIOS: $((Get-CimInstance Win32_BIOS).SMBIOSBIOSVersion)`nGPU: $($g -join '; ')`nRAM: $m GB`nDisks: $($d -join '; ')" 
A~Tools~System information~Windows version, install date and uptime~$o=Get-CimInstance Win32_OperatingSystem; $u=(Get-Date)-$o.LastBootUpTime; "Computer: $($env:COMPUTERNAME)`nWindows: $($o.Caption) $($o.OSArchitecture)`nVersion: $($o.Version) (build $($o.BuildNumber))`nInstalled: $($o.InstallDate)`nUptime: $($u.Days) d $($u.Hours) h $($u.Minutes) min`nFree RAM: $([Math]::Round($o.FreePhysicalMemory/1MB,1)) GB of $([Math]::Round($o.TotalVisibleMemorySize/1MB,1)) GB" 
A~Tools~Driver information~Display, network and audio driver versions~Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceClass -in 'DISPLAY','NET','MEDIA' -and $_.DriverVersion } | Sort-Object DeviceClass | Select-Object DeviceClass,DeviceName,DriverVersion,@{n='Date';e={ if($_.DriverDate){ $_.DriverDate.ToString('yyyy-MM-dd') } }} | Format-Table -AutoSize | Out-String -Width 200
A~Tools~GPU information~GPU model, driver, VRAM and live values~$a=Get-CimInstance Win32_VideoController | Select-Object Name,DriverVersion,@{n='VRAM GB (4 GB max shown)';e={[Math]::Round($_.AdapterRAM/1GB,1)}},CurrentRefreshRate,VideoModeDescription | Format-List | Out-String; $s=(Get-Command nvidia-smi.exe -ErrorAction SilentlyContinue).Source; $x=''; if($s){ $x="`nnvidia-smi:`n"+(& $s --query-gpu=name,temperature.gpu,utilization.gpu,memory.used,memory.total,power.draw,clocks.sm --format=csv | Out-String) }; $a+$x
A~Tools~RAM information~Speed, XMP/EXPO status and channels~$m=@(Get-CimInstance Win32_PhysicalMemory); $l=foreach($x in $m){ '{0} {1} GB | rated {2} MHz | running {3} MHz | {4}' -f ($x.Manufacturer+'').Trim(),[Math]::Round($x.Capacity/1GB),$x.Speed,$x.ConfiguredClockSpeed,$x.DeviceLocator }; $low=@($m | Where-Object { $_.ConfiguredClockSpeed -lt $_.Speed }).Count; if($m.Count -eq 0){ $s='No data.' }elseif($low){ $s='Running below the rated speed: XMP/EXPO is probably OFF in the BIOS.' }else{ $s='Running at the rated speed.' }; if($m.Count -ge 2){ $ch="$($m.Count) modules installed. Dual channel is likely if they sit in the matching slots (usually A2 and B2)." }else{ $ch='Only 1 module: single channel.' }; ($l -join "`n")+"`n`n$s`n$ch" 
A~Tools~Disk health and temperature~Health, temperature, wear and power-on hours~Get-PhysicalDisk | ForEach-Object { $r=$_ | Get-StorageReliabilityCounter -ErrorAction SilentlyContinue; '{0} | {1} | health {2} | temp {3} C | wear {4}% | power-on {5} h' -f $_.FriendlyName,$_.MediaType,$_.HealthStatus,$r.Temperature,$r.Wear,$r.PowerOnHours } | Out-String
A~Tools~Disk speed test~Writes and reads 512 MB in the temp folder~$f=Join-Path $env:TEMP 'obs_bench.bin'; $sz=512MB; $buf=New-Object byte[] (4MB); (New-Object Random).NextBytes($buf); $sw=[Diagnostics.Stopwatch]::StartNew(); $fs=New-Object IO.FileStream($f,'Create','Write','None',4MB,'WriteThrough'); for($i=0;$i -lt $sz/4MB;$i++){ $fs.Write($buf,0,$buf.Length) }; $fs.Flush(); $fs.Dispose(); $w=$sz/1MB/$sw.Elapsed.TotalSeconds; $sw.Restart(); $fs=New-Object IO.FileStream($f,'Open','Read','None',4MB,'SequentialScan'); while($fs.Read($buf,0,$buf.Length) -gt 0){}; $fs.Dispose(); $r=$sz/1MB/$sw.Elapsed.TotalSeconds; Remove-Item $f -Force; ("Sequential write: {0:N0} MB/s`nSequential read: {1:N0} MB/s (the OS cache can inflate reads)" -f $w,$r)
A~Tools~CPU benchmark~Synthetic integer test, single and all threads~$t=[Environment]::ProcessorCount; $s=[Ob]::CpuBench(2500,1); $m=[Ob]::CpuBench(2500,$t); "Single thread: {0:N0} Mops/s`nAll {3} threads: {1:N0} Mops/s`nScaling: x{2:N1}`n(Only useful to compare runs on this PC.)" -f $s,$m,($m/$s),$t
A~Tools~RAM benchmark~Memory copy speed~("Memory copy speed: {0:N1} GB/s`n(Only useful to compare runs on this PC.)" -f [Ob]::MemBench())
A~Tools~Temperature sensors~ACPI, GPU and disk temperatures when available~$t=@(Get-CimInstance -Namespace root/wmi -ClassName MSAcpi_ThermalZoneTemperature -ErrorAction SilentlyContinue); if($t.Count){ $o=($t | ForEach-Object { '{0}: {1:N0} C' -f $_.InstanceName,($_.CurrentTemperature/10-273.15) }) -join "`n" }else{ $o='This PC does not expose ACPI temperature sensors to Windows. Use HWiNFO for exact CPU values.' }; $s=(Get-Command nvidia-smi.exe -ErrorAction SilentlyContinue).Source; if($s){ $o+="`nNVIDIA GPU: "+(& $s --query-gpu=temperature.gpu --format=csv,noheader)+' C' }; $d=Get-PhysicalDisk | ForEach-Object { $r=$_ | Get-StorageReliabilityCounter -ErrorAction SilentlyContinue; if($r.Temperature){ "$($_.FriendlyName): $($r.Temperature) C" } }; $o+"`n"+($d -join "`n")
A~Tools~Boot time check~Recent boot durations from the Windows log~$e=@(Get-WinEvent -FilterHashtable @{LogName='Microsoft-Windows-Diagnostics-Performance/Operational';Id=100} -MaxEvents 5 -ErrorAction SilentlyContinue); if($e.Count){ ($e | ForEach-Object { $x=([xml]$_.ToXml()).Event.EventData.Data | Where-Object { $_.Name -eq 'BootTime' }; '{0}: boot took {1:N1} s' -f $_.TimeCreated,([double]$x.'#text'/1000) }) -join "`n" }else{ 'Windows has no recent boot performance events.' }
A~Tools~Driver stability check~GPU, disk and hardware errors from the last 7 days~$e=@(Get-WinEvent -FilterHashtable @{LogName='System';Level=1,2,3;StartTime=(Get-Date).AddDays(-7)} -MaxEvents 400 -ErrorAction SilentlyContinue | Where-Object { $_.ProviderName -match 'nvlddmkm|amdkmdag|amdwddmg|Display|Kernel-Power|WHEA|disk|storahci|stornvme|Ntfs' }); if($e.Count){ ($e | Group-Object ProviderName | Sort-Object Count -Descending | Select-Object Count,Name | Format-Table -AutoSize | Out-String)+"`nMany Display or nvlddmkm entries mean GPU driver timeouts. WHEA means hardware errors." }else{ 'No GPU, disk or hardware errors were logged in the last 7 days.' }
A~Tools~Bottleneck check~5 second sample of CPU, GPU, disk and RAM load~$s=@(); for($i=0;$i -lt 5;$i++){ $c=(Get-CimInstance Win32_PerfFormattedData_PerfOS_Processor -Filter "Name='_Total'").PercentProcessorTime; $g=[Math]::Min(100,[double]((Get-CimInstance Win32_PerfFormattedData_GPUPerformanceCounters_GPUEngine -ErrorAction SilentlyContinue | Where-Object { $_.Name -like '*engtype_3D*' } | Measure-Object UtilizationPercentage -Sum).Sum)); $d=(Get-CimInstance Win32_PerfFormattedData_PerfDisk_PhysicalDisk -Filter "Name='_Total'").PercentDiskTime; $o=Get-CimInstance Win32_OperatingSystem; $r=100-[Math]::Round($o.FreePhysicalMemory/$o.TotalVisibleMemorySize*100); $s+=[pscustomobject]@{CPU=[double]$c;GPU=$g;Disk=[Math]::Min(100,[double]$d);RAM=[double]$r}; Start-Sleep 1 }; $a=@{}; foreach($k in 'CPU','GPU','Disk','RAM'){ $a[$k]=[Math]::Round(($s | Measure-Object $k -Average).Average) }; $top=$a.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First 1; ("Average over 5 s:`nCPU {0}%   GPU {1}%   Disk {2}%   RAM {3}%`n`nBusiest part: {4} ({5}%). Run this while a game is running for a meaningful result." -f $a.CPU,$a.GPU,$a.Disk,$a.RAM,$top.Key,$top.Value)
A~Tools~Defender exclusions~Lists current exclusions (read only)~$p=Get-MpPreference; "Excluded paths:`n"+(($p.ExclusionPath) -join "`n")+"`n`nExcluded processes:`n"+(($p.ExclusionProcess) -join "`n")
A~Tools~Audio devices~Lists sound devices and their status~Get-CimInstance Win32_SoundDevice | Select-Object Name,Manufacturer,Status | Format-Table -AutoSize | Out-String
R~Interface~Compact Explorer view~Tighter spacing in file lists~@A~UseCompactMode~D~1~0
R~Interface~Hide sync provider ads in Explorer~Removes OneDrive banners in Explorer~@A~ShowSyncProviderNotifications~D~0~1
R~Interface~Use checkboxes to select items~Adds a checkbox to every item~@A~AutoCheckSelect~D~1~0
R~Interface~Icons instead of thumbnails~Faster folder loading~@A~IconsOnly~D~1~0
R~Interface~Expand navigation pane to current folder~Tree follows the folder you open~@A~NavPaneExpandToCurrentFolder~D~1~0
R~Interface~Open folders in a separate process~More stable Explorer windows~@A~SeparateProcess~D~1~0
R~Interface~Never combine taskbar buttons~Always show window titles~@A~TaskbarGlomLevel~D~2~0
R~Interface~Never combine buttons on other monitors~Same, for extra monitors~@A~MMTaskbarGlomLevel~D~2~0
R~Interface~More pins in Start~Larger pinned area~@A~Start_Layout~D~1~0
R~Interface~Hide recent items in Start~No recent files in Start~@A~Start_TrackDocs~D~0~1
R~Interface~Hide new app notifications in Start~No recently installed prompts~@A~Start_NotifyNewApps~D~0~1
R~Interface~Alt+Tab shows windows only~No browser tabs in Alt+Tab~@A~MultiTaskingAltTabFilter~D~3~X
R~Interface~Faster taskbar previews~Thumbnails appear sooner~@A~ExtendedUIHoverTime~D~100~X
R~Interface~Show more detail when copying~Expanded copy dialog~@V\Explorer\OperationStatusManager~EnthusiastMode~D~1~0
R~Interface~Show all tray icons~Never hide tray icons~@V\Explorer~EnableAutoTray~D~0~1
R~Interface~Allow apps to take focus instantly~Better Alt+Tab switching~HKCU\Control Panel\Desktop~ForegroundLockTimeout~D~0~200000
R~Interface~Hide account notifications in Settings~No account nags in Settings~@V\SystemSettings\AccountNotifications~EnableAccountNotifications~D~0~1
R~Interface~Hide Restore previous versions~Removes the tab from file properties~HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer~NoPreviousVersionsPage~D~1~X
R~Interface~Disable network thumbnails~No thumbnail files on network folders~@U\Explorer~DisableThumbsDBOnNetworkFolders~D~1~X
R~Interface~Larger icon cache~Keeps more icons in memory~@V\Explorer~Max Cached Icons~S~4096~X
R~Interface~Enable long file paths~Allows paths over 260 characters~HKLM\SYSTEM\CurrentControlSet\Control\FileSystem~LongPathsEnabled~D~1~0
R~Interface~Show detailed blue screen info~More detail on crash screens~HKLM\SYSTEM\CurrentControlSet\Control\CrashControl~DisplayParameters~D~1~0
R~Interface~Hide USB notifications~No Device not recognized balloons~HKCU\Software\Microsoft\Shell\USB~DisableNotifications~D~1~X
R~Interface~Disable Narrator hotkey~Win+Enter no longer starts Narrator~HKCU\Software\Microsoft\Narrator\NoRoam~WinEnterLaunchEnabled~D~0~1
R~Interface~Remove Share from right-click menu~Restart Explorer to see it~HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked~{e2bf9676-5f8f-435c-97eb-11607a5bedf7}~S~~X
R~Interface~Remove Include in library from right-click menu~Restart Explorer to see it~HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked~{3dad6c5d-2167-4cae-9914-f99e41c12cfa}~S~~X
R~Interface~Remove Give access to from right-click menu~Restart Explorer to see it~HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked~{f81e9010-6ea4-11ce-a7ff-00aa003ca9f6}~S~~X
R~Interface~Remove Cast to Device from right-click menu~Restart Explorer to see it~HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked~{7AD84985-87B4-4a16-BE58-8B72A5B390F7}~S~~X
R~Interface~Remove Pin to Start from right-click menu~Restart Explorer to see it~HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked~{470C0EBD-5D73-4d58-9CED-E91E22E23282}~S~~X
R~Interface~Remove Open in Terminal from right-click menu~Restart Explorer to see it~HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked~{9F156763-7844-4DC4-B2B1-901F640F5155}~S~~X
R~Interface~Remove Edit with Clipchamp from right-click menu~Restart Explorer to see it~HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked~{8AB635F8-9A67-4698-AB99-784AD929F3B4}~S~~X
R~Privacy~Disable feature management~Stops Windows rotating promo features~@V\ContentDeliveryManager~FeatureManagementEnabled~D~0~1
R~Privacy~Disable content delivery~Stops promo content downloads~@V\ContentDeliveryManager~ContentDeliveryAllowed~D~0~1
R~Privacy~Disable rotating lock screen~No rotating lock screen images~@V\ContentDeliveryManager~RotatingLockScreenEnabled~D~0~1
R~Privacy~Disable lock screen overlay~No tips over the lock screen~@V\ContentDeliveryManager~RotatingLockScreenOverlayEnabled~D~0~1
R~Privacy~Disable lock screen fun facts~No fun facts on the lock screen~@V\ContentDeliveryManager~SubscribedContent-338387Enabled~D~0~1
R~Privacy~Disable timeline suggestions~No suggested activities~@V\ContentDeliveryManager~SubscribedContent-353698Enabled~D~0~1
R~Privacy~Disable Cortana consent~Cortana data sharing off~@V\Search~CortanaConsent~D~0~X
R~Privacy~Block apps from app diagnostics~Sets the app permission to Deny~@V\CapabilityAccessManager\ConsentStore\appDiagnostics~Value~S~Deny~Allow
R~Privacy~Block apps from contacts~Sets the app permission to Deny~@V\CapabilityAccessManager\ConsentStore\contacts~Value~S~Deny~Allow
R~Privacy~Block apps from calendar~Sets the app permission to Deny~@V\CapabilityAccessManager\ConsentStore\appointments~Value~S~Deny~Allow
R~Privacy~Block apps from email~Sets the app permission to Deny~@V\CapabilityAccessManager\ConsentStore\email~Value~S~Deny~Allow
R~Privacy~Block apps from messaging~Sets the app permission to Deny~@V\CapabilityAccessManager\ConsentStore\chat~Value~S~Deny~Allow
R~Privacy~Block apps from tasks~Sets the app permission to Deny~@V\CapabilityAccessManager\ConsentStore\userDataTasks~Value~S~Deny~Allow
R~Privacy~Disable Spotlight in Action Center~No Spotlight suggestions there~@P\CloudContent~DisableWindowsSpotlightOnActionCenter~D~1~X
R~Privacy~Disable Spotlight in Settings~No Spotlight in Settings~@P\CloudContent~DisableWindowsSpotlightOnSettings~D~1~X
R~Privacy~Disable Spotlight welcome experience~No Spotlight welcome page~@P\CloudContent~DisableWindowsSpotlightWindowsWelcomeExperience~D~1~X
R~Privacy~Disable account content suggestions~No account-based promos~@P\CloudContent~DisableConsumerAccountStateContent~D~1~X
R~Privacy~Hide device name in telemetry~Telemetry no longer includes your PC name~@P\DataCollection~AllowDeviceNameInTelemetry~D~0~X
R~Privacy~Block OneSettings downloads~No remote config downloads~@P\DataCollection~DisableOneSettingsDownloads~D~1~X
R~Privacy~Limit diagnostic logs~Smaller diagnostic log collection~@P\DataCollection~LimitDiagnosticLogCollection~D~1~X
R~Privacy~Limit crash dump collection~Smaller dump collection~@P\DataCollection~LimitDumpCollection~D~1~X
R~Privacy~Set maximum telemetry to none~Lowest allowed telemetry level~@P\DataCollection~MaxTelemetryAllowed~D~0~X
R~Privacy~Disable Windows Analytics data~No enhanced diagnostic analytics~@P\DataCollection~LimitEnhancedDiagnosticDataWindowsAnalytics~D~1~X
R~Privacy~Do not send extra error data~Policy-level setting~@P\Windows Error Reporting~DontSendAdditionalData~D~1~X
R~Privacy~Disable error report logging~Policy-level setting~@P\Windows Error Reporting~LoggingDisabled~D~1~X
R~Privacy~Stop malware removal tool reporting~MSRT does not report infections~HKLM\SOFTWARE\Policies\Microsoft\MRT~DontReportInfectionInformation~D~1~X
R~Privacy~Disable clipboard history~Policy: no clipboard history~@P\System~AllowClipboardHistory~D~0~X
R~Privacy~Disable input personalization~Stops learning your typing~HKLM\SOFTWARE\Policies\Microsoft\InputPersonalization~AllowInputPersonalization~D~0~X
R~Privacy~Disable handwriting error reports~No handwriting reports~@P\HandwritingErrorReports~PreventHandwritingErrorReports~D~1~X
R~Privacy~Disable push-to-install~No remote app installs from the Store~@P\PushToInstall~DisablePushToInstall~D~1~X
R~Privacy~Block search from using location~Search ignores your location~@P\Windows Search~AllowSearchToUseLocation~D~0~X
R~Privacy~No web search on metered networks~Search stays local on metered links~@P\Windows Search~ConnectedSearchUseWebOverMeteredConnections~D~0~X
R~Privacy~Disable Wi-Fi auto-connect to hotspots~No automatic open hotspot connections~HKLM\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config~AutoConnectAllowedOEM~D~0~X
R~Debloat~Hide recently added apps in Start~No recently added list~@P\Explorer~HideRecentlyAddedApps~D~1~X
R~Performance~Disable Network Data Usage driver~Removes an always-on driver, needs a restart~HKLM\SYSTEM\CurrentControlSet\Services\Ndu~Start~D~4~2
R~Storage~Larger NTFS MFT zone~Less fragmentation on busy drives~HKLM\SYSTEM\CurrentControlSet\Control\FileSystem~NtfsMftZoneReservation~D~2~X
R~Gaming~Games: latency sensitive scheduling~Marks games as latency sensitive for the scheduler~@S\Tasks\Games~Latency Sensitive~S~True~X
R~Graphics~Games: stay on the DXGI flip path~Windowed games keep flip model~HKCU\System\GameConfigStore~GameDVR_DXGIHonorFSEWindowsCompatible~D~1~0
R~Graphics~Games: EFSE feature flags off~Turns off extra fullscreen flags~HKCU\System\GameConfigStore~GameDVR_EFSEFeatureFlags~D~0~X
R~Gaming~Input subsystem high priority (csrss)~Raises priority of the input handler~HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\csrss.exe\PerfOptions~CpuPriorityClass~D~3~X
C~Gaming~High priority for popular games~CPU and disk priority for CS2, Valorant, Fortnite, Apex and more~$e='cs2.exe','VALORANT-Win64-Shipping.exe','FortniteClient-Win64-Shipping.exe','r5apex.exe','RocketLeague.exe','Overwatch.exe','RainbowSix.exe','RainbowSix_Vulkan.exe','cod.exe','GTA5.exe','eldenring.exe','RobloxPlayerBeta.exe','dota2.exe'; foreach($x in $e){ $k="HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\$x\PerfOptions"; [void](New-Item $k -Force); Set-ItemProperty $k -Name CpuPriorityClass -Value 3 -Type DWord; Set-ItemProperty $k -Name IoPriority -Value 3 -Type DWord }~$e='cs2.exe','VALORANT-Win64-Shipping.exe','FortniteClient-Win64-Shipping.exe','r5apex.exe','RocketLeague.exe','Overwatch.exe','RainbowSix.exe','RainbowSix_Vulkan.exe','cod.exe','GTA5.exe','eldenring.exe','RobloxPlayerBeta.exe','dota2.exe'; foreach($x in $e){ Remove-Item "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\$x\PerfOptions" -Recurse -ErrorAction SilentlyContinue }~Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\cs2.exe\PerfOptions'
C~Performance~Use platform tick~Pairs with disabled dynamic tick, needs a restart~bcdedit /set useplatformtick yes | Out-Null~bcdedit /deletevalue useplatformtick | Out-Null
C~Performance~Remove forced platform clock~Lets Windows pick the timer source, needs a restart~bcdedit /deletevalue useplatformclock | Out-Null~$null
C~Performance~Legacy boot menu (F8)~Brings back the classic F8 boot menu~bcdedit /set bootmenupolicy legacy | Out-Null~bcdedit /set bootmenupolicy standard | Out-Null
C~Performance~Turn off Hyper-V hypervisor~Lower latency, but breaks WSL2, VMs and Memory Integrity~bcdedit /set hypervisorlaunchtype off | Out-Null~bcdedit /set hypervisorlaunchtype auto | Out-Null
C~Power~Wireless adapter: maximum performance~No Wi-Fi power saving in this plan~powercfg -setacvalueindex SCHEME_CURRENT 19cbb8fa-5279-450e-9fac-8a3d5fedd0c1 12bbebe6-58d6-4636-95bb-3217ef867c1a 0; powercfg -setdcvalueindex SCHEME_CURRENT 19cbb8fa-5279-450e-9fac-8a3d5fedd0c1 12bbebe6-58d6-4636-95bb-3217ef867c1a 0; powercfg -setactive SCHEME_CURRENT~powercfg -setacvalueindex SCHEME_CURRENT 19cbb8fa-5279-450e-9fac-8a3d5fedd0c1 12bbebe6-58d6-4636-95bb-3217ef867c1a 0; powercfg -setdcvalueindex SCHEME_CURRENT 19cbb8fa-5279-450e-9fac-8a3d5fedd0c1 12bbebe6-58d6-4636-95bb-3217ef867c1a 2; powercfg -setactive SCHEME_CURRENT
C~Power~Intel graphics: maximum performance~Intel GPU power mode in this plan~powercfg -setacvalueindex SCHEME_CURRENT 44f3beca-a7c0-460e-9df2-bb8b99e0cba6 3619c3f2-afb2-4afc-b0e9-e7fef372de36 2; powercfg -setdcvalueindex SCHEME_CURRENT 44f3beca-a7c0-460e-9df2-bb8b99e0cba6 3619c3f2-afb2-4afc-b0e9-e7fef372de36 2; powercfg -setactive SCHEME_CURRENT~powercfg -setacvalueindex SCHEME_CURRENT 44f3beca-a7c0-460e-9df2-bb8b99e0cba6 3619c3f2-afb2-4afc-b0e9-e7fef372de36 1; powercfg -setdcvalueindex SCHEME_CURRENT 44f3beca-a7c0-460e-9df2-bb8b99e0cba6 3619c3f2-afb2-4afc-b0e9-e7fef372de36 1; powercfg -setactive SCHEME_CURRENT
C~AMD~AMD power slider: best performance~AMD GPU power mode in this plan~powercfg -setacvalueindex SCHEME_CURRENT c763b4ec-0e50-4b6b-9bed-2b92a6ee884e 7ec1751b-60ed-4588-afb5-9819d3d77d90 3; powercfg -setdcvalueindex SCHEME_CURRENT c763b4ec-0e50-4b6b-9bed-2b92a6ee884e 7ec1751b-60ed-4588-afb5-9819d3d77d90 3; powercfg -setactive SCHEME_CURRENT~powercfg -setacvalueindex SCHEME_CURRENT c763b4ec-0e50-4b6b-9bed-2b92a6ee884e 7ec1751b-60ed-4588-afb5-9819d3d77d90 1; powercfg -setdcvalueindex SCHEME_CURRENT c763b4ec-0e50-4b6b-9bed-2b92a6ee884e 7ec1751b-60ed-4588-afb5-9819d3d77d90 1; powercfg -setactive SCHEME_CURRENT
C~Power~Switchable graphics: maximum performance~Prefers the fast GPU in this plan~powercfg -setacvalueindex SCHEME_CURRENT e276e160-7cb0-43c6-b20b-73f5dce39954 a1662ab2-9d34-4e53-ba8b-2639b9e20857 3; powercfg -setdcvalueindex SCHEME_CURRENT e276e160-7cb0-43c6-b20b-73f5dce39954 a1662ab2-9d34-4e53-ba8b-2639b9e20857 3; powercfg -setactive SCHEME_CURRENT~powercfg -setacvalueindex SCHEME_CURRENT e276e160-7cb0-43c6-b20b-73f5dce39954 a1662ab2-9d34-4e53-ba8b-2639b9e20857 1; powercfg -setdcvalueindex SCHEME_CURRENT e276e160-7cb0-43c6-b20b-73f5dce39954 a1662ab2-9d34-4e53-ba8b-2639b9e20857 1; powercfg -setactive SCHEME_CURRENT
C~Power~Disable USB 3 link power management~USB 3 links stay active~powercfg -setacvalueindex SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3 d4e98f31-5ffe-4ce1-be31-1b38b384c009 0; powercfg -setdcvalueindex SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3 d4e98f31-5ffe-4ce1-be31-1b38b384c009 0; powercfg -setactive SCHEME_CURRENT~powercfg -setacvalueindex SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3 d4e98f31-5ffe-4ce1-be31-1b38b384c009 1; powercfg -setdcvalueindex SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3 d4e98f31-5ffe-4ce1-be31-1b38b384c009 1; powercfg -setactive SCHEME_CURRENT
C~Power~Disable wake timers~Nothing wakes the PC from sleep~powercfg -setacvalueindex SCHEME_CURRENT 238c9fa8-0aad-41ed-83f4-97be242c8f20 bd3b718a-0680-4d9d-8ab2-e1d2b4ac806d 0; powercfg -setdcvalueindex SCHEME_CURRENT 238c9fa8-0aad-41ed-83f4-97be242c8f20 bd3b718a-0680-4d9d-8ab2-e1d2b4ac806d 0; powercfg -setactive SCHEME_CURRENT~powercfg -setacvalueindex SCHEME_CURRENT 238c9fa8-0aad-41ed-83f4-97be242c8f20 bd3b718a-0680-4d9d-8ab2-e1d2b4ac806d 1; powercfg -setdcvalueindex SCHEME_CURRENT 238c9fa8-0aad-41ed-83f4-97be242c8f20 bd3b718a-0680-4d9d-8ab2-e1d2b4ac806d 1; powercfg -setactive SCHEME_CURRENT
C~Power~Disable hybrid sleep~Sleep does not write a hibernation file~powercfg -setacvalueindex SCHEME_CURRENT 238c9fa8-0aad-41ed-83f4-97be242c8f20 94ac6d29-73ce-41a6-809f-6363ba21b47e 0; powercfg -setdcvalueindex SCHEME_CURRENT 238c9fa8-0aad-41ed-83f4-97be242c8f20 94ac6d29-73ce-41a6-809f-6363ba21b47e 0; powercfg -setactive SCHEME_CURRENT~powercfg -setacvalueindex SCHEME_CURRENT 238c9fa8-0aad-41ed-83f4-97be242c8f20 94ac6d29-73ce-41a6-809f-6363ba21b47e 1; powercfg -setdcvalueindex SCHEME_CURRENT 238c9fa8-0aad-41ed-83f4-97be242c8f20 94ac6d29-73ce-41a6-809f-6363ba21b47e 1; powercfg -setactive SCHEME_CURRENT
C~Power~Pause desktop slideshow~No wallpaper slideshow power use~powercfg -setacvalueindex SCHEME_CURRENT 0d7dbae2-4294-402a-ba8e-26777e8488cd 309dce9b-bef4-4119-9921-a851fb12f0f4 1; powercfg -setdcvalueindex SCHEME_CURRENT 0d7dbae2-4294-402a-ba8e-26777e8488cd 309dce9b-bef4-4119-9921-a851fb12f0f4 1; powercfg -setactive SCHEME_CURRENT~powercfg -setacvalueindex SCHEME_CURRENT 0d7dbae2-4294-402a-ba8e-26777e8488cd 309dce9b-bef4-4119-9921-a851fb12f0f4 0; powercfg -setdcvalueindex SCHEME_CURRENT 0d7dbae2-4294-402a-ba8e-26777e8488cd 309dce9b-bef4-4119-9921-a851fb12f0f4 0; powercfg -setactive SCHEME_CURRENT
C~Power~Disable processor throttle states~CPU never throttles by policy~powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR 3b04d4fd-1cc7-4f23-ab1c-d1337819c4bb 0; powercfg -setdcvalueindex SCHEME_CURRENT SUB_PROCESSOR 3b04d4fd-1cc7-4f23-ab1c-d1337819c4bb 0; powercfg -setactive SCHEME_CURRENT~powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR 3b04d4fd-1cc7-4f23-ab1c-d1337819c4bb 1; powercfg -setdcvalueindex SCHEME_CURRENT SUB_PROCESSOR 3b04d4fd-1cc7-4f23-ab1c-d1337819c4bb 1; powercfg -setactive SCHEME_CURRENT
C~Power~Never sleep on battery~Sleep timeout off on battery~powercfg /change standby-timeout-dc 0~powercfg /change standby-timeout-dc 15
R~Network~Lower default TTL~TTL 64 instead of 128~HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters~DefaultTTL~D~64~X
R~Network~Shorter TCP time-wait~Ports are reused sooner~HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters~TcpTimedWaitDelay~D~30~X
R~Network~More ephemeral ports~Allows up to 65534 outgoing ports~HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters~MaxUserPort~D~65534~X
R~Network~Disable multicast DNS~Turns off mDNS~HKLM\SYSTEM\CurrentControlSet\Services\Dnscache\Parameters~EnableMDNS~D~0~X
R~Network~Remove QoS bandwidth reservation~Policy: 0 percent reserved for QoS~@P\Psched~NonBestEffortLimit~D~0~X
C~Network~Faster name resolution order~Local and hosts first, then DNS~$p='HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\ServiceProvider'; Set-ItemProperty $p -Name LocalPriority -Value 4 -Type DWord; Set-ItemProperty $p -Name HostsPriority -Value 5 -Type DWord; Set-ItemProperty $p -Name DnsPriority -Value 6 -Type DWord; Set-ItemProperty $p -Name NetbtPriority -Value 7 -Type DWord~$p='HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\ServiceProvider'; Set-ItemProperty $p -Name LocalPriority -Value 499 -Type DWord; Set-ItemProperty $p -Name HostsPriority -Value 500 -Type DWord; Set-ItemProperty $p -Name DnsPriority -Value 2000 -Type DWord; Set-ItemProperty $p -Name NetbtPriority -Value 2001 -Type DWord~(Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\ServiceProvider' -ErrorAction SilentlyContinue).DnsPriority -eq 6
C~Network~Disable TCP window heuristics~Keeps auto-tuning predictable~netsh int tcp set heuristics disabled | Out-Null~netsh int tcp set heuristics enabled | Out-Null
R~NVIDIA~NVIDIA: telemetry opt-out (1)~Stops NVIDIA usage reporting~HKLM\SOFTWARE\NVIDIA Corporation\Global\FTS~EnableRID44231~D~0~X
R~NVIDIA~NVIDIA: telemetry opt-out (2)~Stops NVIDIA usage reporting~HKLM\SOFTWARE\NVIDIA Corporation\Global\FTS~EnableRID64640~D~0~X
R~NVIDIA~NVIDIA: telemetry opt-out (3)~Stops NVIDIA usage reporting~HKLM\SOFTWARE\NVIDIA Corporation\Global\FTS~EnableRID66610~D~0~X
R~NVIDIA~NVIDIA: control panel opt-out~Opts out of NVIDIA data collection~HKLM\SOFTWARE\NVIDIA Corporation\NvControlPanel2\Client~OptInOrOutPreference~D~0~X
C~AMD~AMD: disable stutter mode~AMD cards only~AmdSet StutterMode 0~AmdSet StutterMode 1
C~AMD~AMD: disable compute preemption~AMD cards only~AmdSet KMD_EnableComputePreemption 0~AmdSet KMD_EnableComputePreemption 1
C~AMD~AMD: keep GPU powered~AMD cards only~AmdSet PP_GPUPowerDownEnabled 0~AmdSet PP_GPUPowerDownEnabled 1
S~AMD External Events Utility~AMD External Events Utility~2~AMD
S~AMD Crash Defender Service~AMD Crash Defender Service~2~AMD
T~\StartDVR~AMD
T~\StartCN~AMD
C~Graphics~Enable DirectPlay (old games)~Turns on the legacy DirectPlay feature~Enable-WindowsOptionalFeature -Online -FeatureName DirectPlay -NoRestart | Out-Null~Disable-WindowsOptionalFeature -Online -FeatureName DirectPlay -NoRestart | Out-Null
R~Audio~Audio engine without protected mode~Slightly lower audio latency, may affect DRM audio~HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Audio~DisableProtectedAudioDG~D~1~X
R~Audio~Audio engine high priority~audiodg.exe runs at high CPU priority~HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\audiodg.exe\PerfOptions~CpuPriorityClass~D~3~X
R~Audio~Audio tasks: high scheduling category~Scheduler favors audio~@S\Tasks\Audio~Scheduling Category~S~High~X
R~Audio~Audio tasks: high disk priority~Disk I/O favors audio~@S\Tasks\Audio~SFIO Priority~S~High~X
C~Apps~Discord: do not open on startup~Close Discord first~JsonSet "$env:APPDATA\discord\settings.json" 'OPEN_ON_STARTUP' $false~JsonSet "$env:APPDATA\discord\settings.json" 'OPEN_ON_STARTUP' $true~(JsonGet "$env:APPDATA\discord\settings.json" 'OPEN_ON_STARTUP') -eq $false
C~Apps~Discord: do not minimize to tray~Close Discord first~JsonSet "$env:APPDATA\discord\settings.json" 'MINIMIZE_TO_TRAY' $false~JsonSet "$env:APPDATA\discord\settings.json" 'MINIMIZE_TO_TRAY' $true~(JsonGet "$env:APPDATA\discord\settings.json" 'MINIMIZE_TO_TRAY') -eq $false
C~Apps~Discord: skip host updates~Close Discord first~JsonSet "$env:APPDATA\discord\settings.json" 'SKIP_HOST_UPDATE' $true~JsonSet "$env:APPDATA\discord\settings.json" 'SKIP_HOST_UPDATE' $false~(JsonGet "$env:APPDATA\discord\settings.json" 'SKIP_HOST_UPDATE') -eq $true
C~Apps~Discord: hardware acceleration off~Close Discord first~JsonSet "$env:APPDATA\discord\settings.json" 'enableHardwareAcceleration' $false~JsonSet "$env:APPDATA\discord\settings.json" 'enableHardwareAcceleration' $true~(JsonGet "$env:APPDATA\discord\settings.json" 'enableHardwareAcceleration') -eq $false
C~Apps~Spotify: do not start with Windows~Close Spotify first~PrefSet "$env:APPDATA\Spotify\prefs" 'app.autostart-mode' '"off"'~PrefSet "$env:APPDATA\Spotify\prefs" 'app.autostart-mode' '"minimized"'~(PrefGet "$env:APPDATA\Spotify\prefs" 'app.autostart-mode') -eq '"off"'
C~Apps~Spotify: hardware acceleration off~Close Spotify first~PrefSet "$env:APPDATA\Spotify\prefs" 'ui.hardware_acceleration' 'false'~PrefSet "$env:APPDATA\Spotify\prefs" 'ui.hardware_acceleration' 'true'~(PrefGet "$env:APPDATA\Spotify\prefs" 'ui.hardware_acceleration') -eq 'false'
R~Browsers~Edge: disable Spotlight recommendations~No promo recommendations~HKLM\SOFTWARE\Policies\Microsoft\Edge~SpotlightExperiencesAndRecommendationsEnabled~D~0~X
R~Browsers~Edge: disable web service for errors~No web lookups for error pages~HKLM\SOFTWARE\Policies\Microsoft\Edge~ResolveNavigationErrorsUseWebService~D~0~X
R~Browsers~Edge: disable feedback button~Removes the feedback prompt~HKLM\SOFTWARE\Policies\Microsoft\Edge~UserFeedbackAllowed~D~0~X
R~Browsers~Edge: disable search suggestions~No address bar suggestions~HKLM\SOFTWARE\Policies\Microsoft\Edge~SearchSuggestEnabled~D~0~X
R~Browsers~Edge: disable Bing in address bar~No Bing results in the address bar~HKLM\SOFTWARE\Policies\Microsoft\Edge~AddressBarMicrosoftSearchInBingProviderEnabled~D~0~X
R~Browsers~Edge: enhance images off~No image enhancement~HKLM\SOFTWARE\Policies\Microsoft\Edge~EdgeEnhanceImagesEnabled~D~0~X
R~Browsers~Chrome: disable sync~Stops Chrome sync~HKLM\SOFTWARE\Policies\Google\Chrome~SyncDisabled~D~1~X
R~Browsers~Chrome: disable cleanup tool~Stops the cleanup scanner~HKLM\SOFTWARE\Policies\Google\Chrome~ChromeCleanupEnabled~D~0~X
R~Browsers~Chrome: disable default browser nag~No Make default prompt~HKLM\SOFTWARE\Policies\Google\Chrome~DefaultBrowserSettingEnabled~D~0~X
R~Browsers~Chrome: disable sign-in~No browser sign-in~HKLM\SOFTWARE\Policies\Google\Chrome~BrowserSignin~D~0~X
R~Browsers~Chrome: disable search suggestions~No address bar suggestions~HKLM\SOFTWARE\Policies\Google\Chrome~SearchSuggestEnabled~D~0~X
R~Browsers~Chrome: disable alternate error pages~No web lookups for errors~HKLM\SOFTWARE\Policies\Google\Chrome~AlternateErrorPagesEnabled~D~0~X
R~Browsers~Chrome: disable cloud spell check~Spelling stays local~HKLM\SOFTWARE\Policies\Google\Chrome~SpellCheckServiceEnabled~D~0~X
R~Browsers~Chrome: never preload pages~No network prediction~HKLM\SOFTWARE\Policies\Google\Chrome~NetworkPredictionOptions~D~2~X
R~Browsers~Chrome: disable media recommendations~No media suggestions~HKLM\SOFTWARE\Policies\Google\Chrome~MediaRecommendationsEnabled~D~0~X
R~Browsers~Chrome: disable Privacy Sandbox prompt~No ad privacy prompt~HKLM\SOFTWARE\Policies\Google\Chrome~PrivacySandboxPromptEnabled~D~0~X
R~Browsers~Chrome: disable ad measurement~Privacy Sandbox ad measurement off~HKLM\SOFTWARE\Policies\Google\Chrome~PrivacySandboxAdMeasurementEnabled~D~0~X
R~Browsers~Chrome: disable ad topics~Privacy Sandbox topics off~HKLM\SOFTWARE\Policies\Google\Chrome~PrivacySandboxAdTopicsEnabled~D~0~X
R~Browsers~Chrome: disable site-suggested ads~Privacy Sandbox site ads off~HKLM\SOFTWARE\Policies\Google\Chrome~PrivacySandboxSiteEnabledAdsEnabled~D~0~X
S~gupdate~Google Update (stops Chrome updates)~2~Browsers
S~gupdatem~Google Update, on demand~3~Browsers
S~GoogleChromeElevationService~Chrome Elevation Service~3~Browsers
C~Browsers~Chrome: disable update tasks~Turns off the Google Update scheduled tasks~Get-ScheduledTask | Where-Object { $_.TaskName -like 'GoogleUpdateTaskMachine*' } | Disable-ScheduledTask | Out-Null~Get-ScheduledTask | Where-Object { $_.TaskName -like 'GoogleUpdateTaskMachine*' } | Enable-ScheduledTask | Out-Null
A~Debloat~Remove Xbox Game Bar and overlays~Breaks Game Pass overlays. Uninstalls it for all users~RemoveApp '*XboxGamingOverlay*'; RemoveApp '*XboxIdentityProvider*'; RemoveApp '*Xbox.TCUI*'; RemoveApp '*XboxSpeechToTextOverlay*'
A~Debloat~Remove Xbox app~The Xbox PC app. Uninstalls it for all users~RemoveApp '*GamingApp*'
A~Debloat~Remove Media Player (new)~The new Media Player. Uninstalls it for all users~RemoveApp '*ZuneMusic*'
A~Debloat~Remove Widgets package~Removes the Widgets app. Uninstalls it for all users~RemoveApp '*WebExperience*'
A~Debloat~Remove Bing Search app~Windows search extension. Uninstalls it for all users~RemoveApp '*Microsoft.BingSearch*'
A~Debloat~Remove Copilot app~The Copilot app. Uninstalls it for all users~RemoveApp '*Copilot*'
A~Debloat~Remove Cross Device helper~Phone Link helper. Uninstalls it for all users~RemoveApp '*CrossDevice*'
A~Debloat~Remove Microsoft Family~Family safety app. Uninstalls it for all users~RemoveApp '*MicrosoftFamily*'
A~Debloat~Remove OneNote (store app)~The Store OneNote. Uninstalls it for all users~RemoveApp '*Office.OneNote*'
A~Debloat~Remove Sway~The Sway app. Uninstalls it for all users~RemoveApp '*Office.Sway*'
A~Debloat~Remove Advertising framework~Ad libraries for store apps. Uninstalls it for all users~RemoveApp '*Advertising.Xaml*'
A~Debloat~Remove Paint 3D~Paint 3D. Uninstalls it for all users~RemoveApp '*Microsoft.MSPaint*'
A~Debloat~Remove other promo apps~Hulu, Pinterest, Duolingo, Amazon, Adobe Express, Flipboard, Shazam, Viber, Pandora. Uninstalls it for all users~RemoveApp '*Hulu*'; RemoveApp '*Pinterest*'; RemoveApp '*Duolingo*'; RemoveApp '*Amazon.com.Amazon*'; RemoveApp '*AdobePhotoshopExpress*'; RemoveApp '*Flipboard*'; RemoveApp '*Shazam*'; RemoveApp '*Viber*'; RemoveApp '*Pandora*'
A~Debloat~Remove Edge desktop shortcuts~Deletes the Edge icons from the desktop~Remove-Item "$env:PUBLIC\Desktop\Microsoft Edge.lnk","$env:USERPROFILE\Desktop\Microsoft Edge.lnk" -Force -ErrorAction SilentlyContinue
C~Debloat~Remove Fax and Scan client~Turns off the optional Windows feature (reversible)~Disable-WindowsOptionalFeature -Online -FeatureName FaxServicesClientPackage -NoRestart | Out-Null~Enable-WindowsOptionalFeature -Online -FeatureName FaxServicesClientPackage -NoRestart | Out-Null
C~Debloat~Remove Internet Printing client~Turns off the optional Windows feature (reversible)~Disable-WindowsOptionalFeature -Online -FeatureName Printing-Foundation-InternetPrinting-Client -NoRestart | Out-Null~Enable-WindowsOptionalFeature -Online -FeatureName Printing-Foundation-InternetPrinting-Client -NoRestart | Out-Null
C~Debloat~Remove Telnet client~Turns off the optional Windows feature (reversible)~Disable-WindowsOptionalFeature -Online -FeatureName TelnetClient -NoRestart | Out-Null~Enable-WindowsOptionalFeature -Online -FeatureName TelnetClient -NoRestart | Out-Null
C~Debloat~Remove TFTP client~Turns off the optional Windows feature (reversible)~Disable-WindowsOptionalFeature -Online -FeatureName TFTP -NoRestart | Out-Null~Enable-WindowsOptionalFeature -Online -FeatureName TFTP -NoRestart | Out-Null
C~Debloat~Remove Simple TCP/IP services~Turns off the optional Windows feature (reversible)~Disable-WindowsOptionalFeature -Online -FeatureName SimpleTCP -NoRestart | Out-Null~Enable-WindowsOptionalFeature -Online -FeatureName SimpleTCP -NoRestart | Out-Null
C~Debloat~Remove Legacy Components~Turns off the optional Windows feature (reversible)~Disable-WindowsOptionalFeature -Online -FeatureName LegacyComponents -NoRestart | Out-Null~Enable-WindowsOptionalFeature -Online -FeatureName LegacyComponents -NoRestart | Out-Null
S~DusmSvc~Data Usage~2~Services
S~MSiSCSI~Microsoft iSCSI Initiator~3~Services
S~SNMPTRAP~SNMP Trap~3~Services
S~lmhosts~TCP/IP NetBIOS Helper~3~Services
S~DisplayEnhancementService~Display Enhancement Service~3~Services
S~SessionEnv~Remote Desktop Configuration~3~Services
S~UmRdpService~Remote Desktop Port Redirector~3~Services
S~Wecsvc~Windows Event Collector~3~Services
T~\Microsoft\Windows\Mobile Broadband Accounts\MNO Metadata Parser~Tasks
T~\Microsoft\Windows\SettingSync\BackgroundUploadTask~Tasks
T~\Microsoft\Windows\SettingSync\NetworkStateChangeTask~Tasks
T~\Microsoft\Windows\Work Folders\Work Folders Logon Synchronization~Tasks
T~\Microsoft\Windows\Work Folders\Work Folders Maintenance Work~Tasks
T~\Microsoft\Windows\HelloFace\FODCleanupTask~Tasks
T~\Microsoft\Windows\Management\Provisioning\Cellular~Tasks
T~\Microsoft\Windows\NlaSvc\WiFiTask~Tasks
T~\Microsoft\Windows\Registry\RegIdleBackup~Tasks
T~\Microsoft\Windows\RetailDemo\CleanupOfflineContent~Tasks
T~\Microsoft\Windows\Windows Media Sharing\UpdateLibrary~Tasks
T~\Microsoft\Windows\Flighting\OneSettings\RefreshCache~Tasks
T~\Microsoft\Windows\DUSM\dusmtask~Tasks
T~\Microsoft\Windows\CloudExperienceHost\CreateObjectTask~Tasks
A~Cleanup~Clear font cache~Rebuilt automatically~Stop-Service FontCache -Force -ErrorAction SilentlyContinue; Remove-Item "$env:SystemRoot\ServiceProfiles\LocalService\AppData\Local\FontCache\*" -Recurse -Force -ErrorAction SilentlyContinue; Start-Service FontCache -ErrorAction SilentlyContinue
A~Cleanup~Reset Store cache~Runs wsreset~Start-Process wsreset.exe -WindowStyle Hidden -Wait
A~Cleanup~Rebuild search index~Deletes the index, Windows rebuilds it~Stop-Service WSearch -Force -ErrorAction SilentlyContinue; Remove-Item "$env:ProgramData\Microsoft\Search\Data\Applications\Windows\*" -Recurse -Force -ErrorAction SilentlyContinue; Start-Service WSearch -ErrorAction SilentlyContinue
A~Cleanup~Clear Steam download cache~Close Steam first~Remove-Item "${env:ProgramFiles(x86)}\Steam\appcache\httpcache\*","${env:ProgramFiles(x86)}\Steam\logs\*" -Recurse -Force -ErrorAction SilentlyContinue
A~Cleanup~Clear Epic Games logs and crash reports~Close the launcher first~Remove-Item "$env:LOCALAPPDATA\EpicGamesLauncher\Saved\Logs\*","$env:LOCALAPPDATA\EpicGamesLauncher\Saved\Crashes\*" -Recurse -Force -ErrorAction SilentlyContinue
A~Cleanup~Run all cache cleaners~Runs every light cleaner above in one go~$n=0; foreach($t in @($Vis | Where-Object { $_.Type -eq 'A' -and $_.Cat -eq 'Cleanup' -and $_.Name -notmatch 'component store|Winsock|TCP/IP|Retrim|event logs|Rebuild search|Reset Store|Run all' })){ try{ Invoke-Expression $t.P[0] | Out-Null; $n++ }catch{} }; "Ran $n cleaners."
C~OldPC~Apply best-performance visual effects now~Turns off animations, fades and shadows instantly, no sign-out needed~[Ob]::Effects($false)~[Ob]::Effects($true)
R~OldPC~Show no window contents while dragging~Dragging shows only an outline, much lighter on weak GPUs~HKCU\Control Panel\Desktop~DragFullWindows~S~0~1
R~OldPC~Remove wallpaper image (saves memory)~No picture to keep in memory. Applies after you sign out~HKCU\Control Panel\Desktop~Wallpaper~S~~X
R~OldPC~Use a solid background colour~Desktop shows a plain colour. Applies after you sign out~@V\Explorer\Wallpapers~BackgroundType~D~1~0
R~OldPC~Disable acrylic blur on sign-in screen~No blur effect when signing in~@P\System~DisableAcrylicBackgroundOnLogon~D~1~X
R~OldPC~Win10: Hide People button~Removes the People icon from the taskbar~@A\People~PeopleBand~D~0~1
R~OldPC~Win10: Hide Meet Now~Removes the Meet Now icon from the taskbar~HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer~HideSCAMeetNow~D~1~X
R~OldPC~Win10: Hide News and Interests~Removes the news widget from the taskbar~@V\Feeds~ShellFeedsTaskbarViewMode~D~2~X
R~OldPC~Win10: Hide Cortana button~Removes the Cortana icon from the taskbar~@A~ShowCortanaButton~D~0~1
C~OldPC~Defender: limit scan CPU to 20 percent~Windows Defender keeps protecting you but scans use less CPU~Set-MpPreference -ScanAvgCPULoadFactor 20~Set-MpPreference -ScanAvgCPULoadFactor 50~(Get-MpPreference).ScanAvgCPULoadFactor -le 20
C~OldPC~Defender: scan at low CPU priority~Scans yield to the programs you use~Set-MpPreference -EnableLowCpuPriority $true~Set-MpPreference -EnableLowCpuPriority $false~[bool](Get-MpPreference).EnableLowCpuPriority
R~OldPC~Defer feature updates~Keeps big Windows upgrades from installing on their own~@P\WindowsUpdate~DeferFeatureUpdates~D~1~X
R~OldPC~Defer feature updates by one year~Waits 365 days before offering a feature update~@P\WindowsUpdate~DeferFeatureUpdatesPeriodInDays~D~365~X
S~TabletInputService~Touch Keyboard and Handwriting Panel~3~OldPC
S~SensrSvc~Sensor Monitoring Service~3~OldPC
S~SensorService~Sensor Service~3~OldPC
S~SensorDataService~Sensor Data Service~3~OldPC
S~SmsRouter~SMS Router Service~3~OldPC
S~LxssManager~Linux subsystem manager (WSL)~3~OldPC
T~\Microsoft\Windows\Maintenance\WinSAT~OldPC
T~\Microsoft\Windows\Diagnosis\Scheduled~OldPC
C~OldPC~Low RAM: Fixed-size pagefile (1.5x RAM)~Stops the pagefile from growing and shrinking, needs a restart~$mb=[int]((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1MB); $sz=[uint32][Math]::Min(8192,[Math]::Max(2048,[int]($mb*1.5))); Set-CimInstance -InputObject (Get-CimInstance Win32_ComputerSystem) -Property @{AutomaticManagedPagefile=$false}; $pf=@(Get-CimInstance Win32_PageFileSetting); if($pf.Count){ foreach($p in $pf){ Set-CimInstance -InputObject $p -Property @{InitialSize=$sz;MaximumSize=$sz} } }else{ [void](New-CimInstance -ClassName Win32_PageFileSetting -Property @{Name="$env:SystemDrive\pagefile.sys";InitialSize=$sz;MaximumSize=$sz}) }~Set-CimInstance -InputObject (Get-CimInstance Win32_ComputerSystem) -Property @{AutomaticManagedPagefile=$true}~-not (Get-CimInstance Win32_ComputerSystem).AutomaticManagedPagefile
R~OldPC~Low RAM: Edge sleeping tabs~Edge puts unused tabs to sleep and frees their memory~HKLM\SOFTWARE\Policies\Microsoft\Edge~SleepingTabsEnabled~D~1~X
R~OldPC~Low RAM: Edge sleeps tabs after 5 minutes~Sleeping tabs start after 300 seconds~HKLM\SOFTWARE\Policies\Microsoft\Edge~SleepingTabsTimeout~D~300~X
C~OldPC~Limit System Restore disk space to 5 percent~Restore points use less of a small drive~vssadmin resize shadowstorage /for=$env:SystemDrive /on=$env:SystemDrive /maxsize=5% | Out-Null~vssadmin resize shadowstorage /for=$env:SystemDrive /on=$env:SystemDrive /maxsize=10% | Out-Null
C~OldPC~Smaller hibernation file~Hibernation keeps Fast Startup but takes less disk space~powercfg /hibernate /type reduced | Out-Null~powercfg /hibernate /type full | Out-Null
A~OldPC~HDD: Defragment the system drive~Rearranges files on a hard drive for faster loading. Can take a long time~#async $d=$env:SystemDrive.TrimEnd(':'); $mt=[string](Get-Partition -DriveLetter $d | Get-Disk | Get-PhysicalDisk).MediaType; if($mt -eq 'SSD'){ 'The system drive is an SSD. Defragmenting is not needed.' }else{ Optimize-Volume -DriveLetter $d -Defrag -Verbose 4>&1 | Out-String }
A~OldPC~HDD: Schedule a disk check at next restart~Finds and repairs file system errors on the next boot~#async cmd.exe /c "echo Y| chkdsk $env:SystemDrive /f" | Out-String
A~OldPC~Check and repair Windows files (SFC)~Scans protected system files and repairs damaged ones. Takes a few minutes~#async $o=(sfc /scannow | Out-String) -replace "`0",""; $o
A~OldPC~Delete Windows.old~Frees several GB after an upgrade. You can no longer go back to the old version~#async if([System.Windows.MessageBox]::Show('Delete Windows.old? You will no longer be able to go back to the previous Windows version.','Obsidian Optimizer','YesNo','Warning') -ne 'Yes'){ 'Cancelled.' }else{ $p="$env:SystemDrive\Windows.old"; if(-not (Test-Path -LiteralPath $p)){ 'There is no Windows.old folder on this PC.' }else{ $gb=(Get-ChildItem -LiteralPath $p -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum/1GB; takeown /F $p /R /A /D Y | Out-Null; icacls $p /grant '*S-1-5-32-544:F' /T /C /Q | Out-Null; Remove-Item -LiteralPath $p -Recurse -Force -ErrorAction SilentlyContinue; if(Test-Path -LiteralPath $p){ 'Some files could not be removed. Use Disk Cleanup, Previous Windows installations.' }else{ 'Removed Windows.old, about {0:N1} GB freed.' -f $gb } } }
A~OldPC~Remove leftover upgrade files~Deletes Windows10Upgrade and the temporary upgrade folders~#async $n=0; foreach($d in @(Get-ChildItem ($env:SystemDrive+[char]92) -Force -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -like '$Windows.*' -or $_.Name -eq 'Windows10Upgrade' })){ takeown /F $d.FullName /R /A /D Y | Out-Null; icacls $d.FullName /grant '*S-1-5-32-544:F' /T /C /Q | Out-Null; Remove-Item -LiteralPath $d.FullName -Recurse -Force -ErrorAction SilentlyContinue; $n++ }; if($n){ "Removed $n leftover upgrade folder(s)." }else{ 'No leftover upgrade folders were found.' }
C~OldPC~Security trade-off: turn off Spectre and Meltdown fixes~Faster on old CPUs but removes protection against these attacks. Needs a restart~$p='HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management'; Set-ItemProperty $p -Name FeatureSettingsOverride -Value 3 -Type DWord; Set-ItemProperty $p -Name FeatureSettingsOverrideMask -Value 3 -Type DWord~$p='HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management'; Remove-ItemProperty $p -Name FeatureSettingsOverride,FeatureSettingsOverrideMask -ErrorAction SilentlyContinue~(Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management' -ErrorAction SilentlyContinue).FeatureSettingsOverride -eq 3
R~OldPC~Security trade-off: turn off Memory Integrity (HVCI)~Less overhead on old CPUs but removes a Windows security layer. Needs a restart~HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity~Enabled~D~0~X
S~NvContainerLocalSystem~NVIDIA GeForce Experience container (turns off recording and GFE features)~2~NVIDIA
S~NvContainerNetworkService~NVIDIA network container (GeForce Experience)~2~NVIDIA
C~Network~Increase receive buffers (512)~More room for incoming packets. The adapter reconnects briefly~Get-NetAdapter -Physical | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -RegistryKeyword '*ReceiveBuffers' -RegistryValue 512 -ErrorAction SilentlyContinue }~Get-NetAdapter -Physical | ForEach-Object { Reset-NetAdapterAdvancedProperty -Name $_.Name -RegistryKeyword '*ReceiveBuffers' -ErrorAction SilentlyContinue }
C~Network~Increase transmit buffers (512)~More room for outgoing packets. The adapter reconnects briefly~Get-NetAdapter -Physical | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -RegistryKeyword '*TransmitBuffers' -RegistryValue 512 -ErrorAction SilentlyContinue }~Get-NetAdapter -Physical | ForEach-Object { Reset-NetAdapterAdvancedProperty -Name $_.Name -RegistryKeyword '*TransmitBuffers' -ErrorAction SilentlyContinue }
A~NVIDIA~Clear NVIDIA driver installer files~Deletes C:\NVIDIA and the GeForce Experience download folder~Remove-Item "$env:SystemDrive\NVIDIA","$env:ProgramData\NVIDIA Corporation\Downloader" -Recurse -Force -ErrorAction SilentlyContinue
A~AMD~Clear AMD driver installer files~Deletes C:\AMD (extracted driver packages)~Remove-Item "$env:SystemDrive\AMD" -Recurse -Force -ErrorAction SilentlyContinue
A~Tools~Show boot configuration (BCDEdit)~Lists every boot setting, including the timer options~bcdedit /enum all | Out-String
A~Backup~Back up boot configuration~Exports the boot configuration so it can be restored~$d="$AppDir\Backups"; New-Item $d -ItemType Directory -Force | Out-Null; $f="$d\bcd-$(Get-Date -Format yyyyMMdd-HHmmss).bak"; bcdedit /export $f | Out-Null; if(Test-Path -LiteralPath $f){ "Saved the boot configuration to $f" }else{ "The backup could not be created." }
A~Backup~Restore boot configuration from backup~Re-imports the newest boot configuration backup~$f=@(Get-ChildItem "$AppDir\Backups\bcd-*.bak" -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending)[0]; if(-not $f){ "There is no boot configuration backup yet. Press Back up boot configuration first." }elseif([Windows.MessageBox]::Show("Restore the boot configuration from $($f.Name)?","Obsidian Optimizer","YesNo","Warning") -eq "Yes"){ bcdedit /import $f.FullName | Out-Null; "Restored from $($f.Name). Restart Windows." }else{ "Cancelled." }
A~Backup~Remove BCDEdit timer and boot tweaks~Deletes the timer, boot logo, boot menu and hypervisor values so Windows uses its defaults~$r=@(); foreach($v in "disabledynamictick","useplatformtick","useplatformclock","bootux","bootmenupolicy","hypervisorlaunchtype"){ bcdedit /deletevalue $v 2>&1 | Out-Null; if($LASTEXITCODE -eq 0){ $r+="$v : removed, Windows default is used" }else{ $r+="$v : was not set" } }; ($r -join "`n")+"`n`nRestart Windows to apply."
A~Backup~Import a power plan (.pow)~Imports a power plan file, then activate it on the CPU page~Add-Type -AssemblyName System.Windows.Forms; $d=New-Object System.Windows.Forms.OpenFileDialog; $d.Filter="Power plans (*.pow)|*.pow"; $d.Title="Choose a power plan file"; if($d.ShowDialog() -eq "OK"){ $o=(powercfg /import $d.FileName 2>&1 | Out-String).Trim(); if($LASTEXITCODE -eq 0){ "Imported. $o`nOpen the CPU page to see and activate it." }else{ "Import failed: $o" } }else{ "Cancelled." }
C~Latency~Advanced: Enable MSI mode for the graphics card~Message signaled interrupts lower GPU interrupt latency, restart needed~foreach($d in @(Get-PnpDevice -Class Display -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.InstanceId -like 'PCI\*' })){ $k='HKLM:\SYSTEM\CurrentControlSet\Enum\'+$d.InstanceId+'\Device Parameters\Interrupt Management\MessageSignaledInterruptProperties'; if(-not (Test-Path -LiteralPath $k)){ [void](New-Item -Path $k -Force) }; $o=Get-ItemProperty -LiteralPath $k -ErrorAction SilentlyContinue; if($null -eq $o.ObsidianOldMSI){ $v=255; if($null -ne $o.MSISupported){ $v=[int]$o.MSISupported }; [void](New-ItemProperty -LiteralPath $k -Name ObsidianOldMSI -Value $v -PropertyType DWord -Force) }; [void](New-ItemProperty -LiteralPath $k -Name MSISupported -Value 1 -PropertyType DWord -Force) }~foreach($d in @(Get-PnpDevice -Class Display -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.InstanceId -like 'PCI\*' })){ $k='HKLM:\SYSTEM\CurrentControlSet\Enum\'+$d.InstanceId+'\Device Parameters\Interrupt Management\MessageSignaledInterruptProperties'; $o=Get-ItemProperty -LiteralPath $k -ErrorAction SilentlyContinue; if($o -and $null -ne $o.ObsidianOldMSI){ if([int]$o.ObsidianOldMSI -eq 255){ Remove-ItemProperty -LiteralPath $k -Name MSISupported -ErrorAction SilentlyContinue }else{ [void](New-ItemProperty -LiteralPath $k -Name MSISupported -Value ([int]$o.ObsidianOldMSI) -PropertyType DWord -Force) }; Remove-ItemProperty -LiteralPath $k -Name ObsidianOldMSI -ErrorAction SilentlyContinue } }~$x=@(Get-PnpDevice -Class Display -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.InstanceId -like 'PCI\*' }); ($x.Count -gt 0) -and (@($x | Where-Object { (Get-ItemProperty -LiteralPath ('HKLM:\SYSTEM\CurrentControlSet\Enum\'+$_.InstanceId+'\Device Parameters\Interrupt Management\MessageSignaledInterruptProperties') -ErrorAction SilentlyContinue).MSISupported -ne 1 }).Count -eq 0)
C~Latency~Advanced: Enable MSI mode for network adapters~Message signaled interrupts for physical network cards, restart needed~foreach($d in @(Get-PnpDevice -Class Net -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.InstanceId -like 'PCI\*' })){ $k='HKLM:\SYSTEM\CurrentControlSet\Enum\'+$d.InstanceId+'\Device Parameters\Interrupt Management\MessageSignaledInterruptProperties'; if(-not (Test-Path -LiteralPath $k)){ [void](New-Item -Path $k -Force) }; $o=Get-ItemProperty -LiteralPath $k -ErrorAction SilentlyContinue; if($null -eq $o.ObsidianOldMSI){ $v=255; if($null -ne $o.MSISupported){ $v=[int]$o.MSISupported }; [void](New-ItemProperty -LiteralPath $k -Name ObsidianOldMSI -Value $v -PropertyType DWord -Force) }; [void](New-ItemProperty -LiteralPath $k -Name MSISupported -Value 1 -PropertyType DWord -Force) }~foreach($d in @(Get-PnpDevice -Class Net -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.InstanceId -like 'PCI\*' })){ $k='HKLM:\SYSTEM\CurrentControlSet\Enum\'+$d.InstanceId+'\Device Parameters\Interrupt Management\MessageSignaledInterruptProperties'; $o=Get-ItemProperty -LiteralPath $k -ErrorAction SilentlyContinue; if($o -and $null -ne $o.ObsidianOldMSI){ if([int]$o.ObsidianOldMSI -eq 255){ Remove-ItemProperty -LiteralPath $k -Name MSISupported -ErrorAction SilentlyContinue }else{ [void](New-ItemProperty -LiteralPath $k -Name MSISupported -Value ([int]$o.ObsidianOldMSI) -PropertyType DWord -Force) }; Remove-ItemProperty -LiteralPath $k -Name ObsidianOldMSI -ErrorAction SilentlyContinue } }~$x=@(Get-PnpDevice -Class Net -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.InstanceId -like 'PCI\*' }); ($x.Count -gt 0) -and (@($x | Where-Object { (Get-ItemProperty -LiteralPath ('HKLM:\SYSTEM\CurrentControlSet\Enum\'+$_.InstanceId+'\Device Parameters\Interrupt Management\MessageSignaledInterruptProperties') -ErrorAction SilentlyContinue).MSISupported -ne 1 }).Count -eq 0)
A~Latency~Start 0.5 ms timer holder~Keeps the Windows timer at its finest step for smoother frame pacing, lasts until restart~#async $f="$AppDir\obs-timer.ps1"; $run=@(Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" -ErrorAction SilentlyContinue | Where-Object { $_.CommandLine -like '*obs-timer.ps1*' }); if(-not $run.Count){ Set-Content -LiteralPath $f -Encoding ASCII -Value @('Add-Type -MemberDefinition ''[DllImport("ntdll.dll")] public static extern int NtSetTimerResolution(uint d,bool s,out uint c);'' -Name T -Namespace O','$u=[uint32]0','[void][O.T]::NtSetTimerResolution(5000,$true,[ref]$u)','while($true){ Start-Sleep 3600 }'); Start-Process powershell -WindowStyle Hidden -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-File',('"'+$f+'"'); Start-Sleep 2 }; Add-Type -MemberDefinition '[DllImport("ntdll.dll")] public static extern int NtQueryTimerResolution(out uint mn,out uint mx,out uint cur);' -Name Q -Namespace O; $a=[uint32]0; $b=[uint32]0; $c=[uint32]0; [void][O.Q]::NtQueryTimerResolution([ref]$a,[ref]$b,[ref]$c); $s=''; if($run.Count){ $s='The timer holder was already running. ' }; $s+=('Timer resolution now: {0:N3} ms (best possible {1:N3} ms). It lasts until you stop it or restart Windows.' -f ($c/10000),($b/10000)); $s
A~Latency~Stop timer holder~Returns the Windows timer to normal~#async $run=@(Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" -ErrorAction SilentlyContinue | Where-Object { $_.CommandLine -like '*obs-timer.ps1*' }); foreach($p in $run){ Stop-Process -Id $p.ProcessId -Force -ErrorAction SilentlyContinue }; if($run.Count){ 'Timer holder stopped. Windows uses its normal timer again.' }else{ 'The timer holder was not running.' }
A~Latency~Timer resolution status~Shows the current system timer step~#async Add-Type -MemberDefinition '[DllImport("ntdll.dll")] public static extern int NtQueryTimerResolution(out uint mn,out uint mx,out uint cur);' -Name Q -Namespace O; $a=[uint32]0; $b=[uint32]0; $c=[uint32]0; [void][O.Q]::NtQueryTimerResolution([ref]$a,[ref]$b,[ref]$c); "Current system timer: {0:N3} ms`nSlowest: {1:N3} ms, fastest possible: {2:N3} ms`nA value near 0.5 ms means a program or the timer holder is requesting high precision." -f ($c/10000),($a/10000),($b/10000)
R~Performance~Skip network search for folders~Explorer stops looking for shared folders and printers on the network~HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer~NoNetCrawling~D~1~X
R~Performance~No thumbnails on network folders~Faster browsing of network shares~HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer~DisableThumbnailsOnNetworkFolders~D~1~X
A~Tools~Duplicate file finder~Finds identical files over 1 MB in Downloads, Documents, Desktop, Pictures, Videos and Music. Deletes nothing~$d=@('Downloads','Documents','Desktop','Pictures','Videos','Music') | ForEach-Object { Join-Path $env:USERPROFILE $_ } | Where-Object { Test-Path -LiteralPath $_ }; $f=@(Get-ChildItem -LiteralPath $d -Recurse -File -ErrorAction SilentlyContinue | Where-Object { $_.Length -gt 1MB }); $g=@($f | Group-Object Length | Where-Object { $_.Count -gt 1 } | Select-Object -First 300); $dup=@(); foreach($x in $g){ $hs=@($x.Group | ForEach-Object { try{ [pscustomobject]@{H=(Get-FileHash -LiteralPath $_.FullName -Algorithm SHA1 -ErrorAction Stop).Hash;F=$_} }catch{} } | Group-Object H | Where-Object { $_.Count -gt 1 }); foreach($h in $hs){ $dup+=[pscustomobject]@{Size=$h.Group[0].F.Length;Files=@($h.Group | ForEach-Object { $_.F.FullName })} } }; if(-not $dup.Count){ 'No duplicate files larger than 1 MB were found in your personal folders.' }else{ $w=($dup | ForEach-Object { $_.Size*($_.Files.Count-1) } | Measure-Object -Sum).Sum; ('Duplicate sets: {0}, wasted space: {1:N0} MB. Nothing was deleted.' -f $dup.Count,($w/1MB)); foreach($s in ($dup | Sort-Object { $_.Size*($_.Files.Count-1) } -Descending | Select-Object -First 15)){ ''; ('{0:N0} MB x {1} copies' -f ($s.Size/1MB),$s.Files.Count); $s.Files } }
A~Tools~Largest files finder~The 25 biggest files over 200 MB in your user folder~Get-ChildItem -LiteralPath $env:USERPROFILE -Recurse -File -Force -ErrorAction SilentlyContinue | Where-Object { $_.Length -gt 200MB } | Sort-Object Length -Descending | Select-Object -First 25 | ForEach-Object { '{0,8:N0} MB  {1}' -f ($_.Length/1MB),$_.FullName }
A~Tools~Battery health~Design capacity against current full charge capacity~$s=Get-CimInstance -Namespace root\wmi -ClassName BatteryStaticData -ErrorAction SilentlyContinue | Select-Object -First 1; $f=Get-CimInstance -Namespace root\wmi -ClassName BatteryFullChargedCapacity -ErrorAction SilentlyContinue | Select-Object -First 1; if(-not $s -or -not $f -or -not $s.DesignedCapacity){ 'No battery was found (desktop PC) or the battery does not report its capacity.' }else{ $h=[Math]::Round($f.FullChargedCapacity/$s.DesignedCapacity*100,1); $m='The battery is in good shape.'; if($h -lt 60){ $m='The battery is worn out. A new one restores runtime and full performance on battery.' }elseif($h -lt 80){ $m='The battery shows normal wear.' }; "Design capacity: $($s.DesignedCapacity) mWh`nFull charge capacity: $($f.FullChargedCapacity) mWh`nBattery health: $h percent`n$m" }
A~Tools~Crash and blue screen report~Blue screens, hard resets and app crashes of the last 30 days~$s=(Get-Date).AddDays(-30); $b=@(Get-WinEvent -FilterHashtable @{LogName='System';Id=1001;ProviderName='Microsoft-Windows-WER-SystemErrorReporting';StartTime=$s} -ErrorAction SilentlyContinue); $k=@(Get-WinEvent -FilterHashtable @{LogName='System';Id=41;StartTime=$s} -ErrorAction SilentlyContinue); $a=@(Get-WinEvent -FilterHashtable @{LogName='Application';Id=1000;StartTime=$s} -ErrorAction SilentlyContinue); "Last 30 days`nBlue screens: $($b.Count)`nUnexpected shutdowns (power loss or hard reset): $($k.Count)`nApp crashes: $($a.Count)"; if($b.Count){ ''; 'Last blue screen: '+$b[0].TimeCreated+' - '+(($b[0].Message -split "`n")[0]) }; if($a.Count){ ''; 'Apps that crash most:'; $a | Group-Object { [string]$_.Properties[0].Value } | Sort-Object Count -Descending | Select-Object -First 8 | ForEach-Object { '{0,4}x  {1}' -f $_.Count,$_.Name } }
A~Tools~Old driver check~Oldest display, network, audio, Bluetooth, storage and USB drivers~Get-CimInstance Win32_PnPSignedDriver -ErrorAction SilentlyContinue | Where-Object { $_.DriverDate -and $_.DeviceName -and $_.Manufacturer -notmatch 'Microsoft' -and @('DISPLAY','NET','MEDIA','BLUETOOTH','HDC','SCSIADAPTER','USB') -contains $_.DeviceClass } | Sort-Object DriverDate | Select-Object -First 15 | ForEach-Object { '{0} ({1}), version {2}, {3:N1} years old' -f $_.DeviceName,$_.DeviceClass,$_.DriverVersion,(((Get-Date)-$_.DriverDate).TotalDays/365) }
A~Tools~Power efficiency scan~Runs powercfg energy analysis for 10 seconds and lists problems~$o=(powercfg /energy /output "$env:TEMP\obs-energy.html" /duration 10 2>&1 | Out-String); $l=@($o -split "`n" | Where-Object { $_ -match 'Errors|Warnings|Information|problems' } | ForEach-Object { $_.Trim() }); if($l.Count){ $l } else { $o.Trim() }; ''; "The full report was saved to $env:TEMP\obs-energy.html"
A~Tools~Apps using the network~Which programs hold the most open connections~Get-NetTCPConnection -State Established -ErrorAction SilentlyContinue | Group-Object OwningProcess | Sort-Object Count -Descending | Select-Object -First 12 | ForEach-Object { $p=Get-Process -Id ([int]$_.Name) -ErrorAction SilentlyContinue; $n='PID '+$_.Name; if($p){ $n=$p.ProcessName }; '{0,4} connections  {1}' -f $_.Count,$n }
C~Performance~SSD: Disable page combining~Windows stops scanning RAM for duplicate pages, saves CPU, restart needed~Disable-MMAgent -PageCombining~Enable-MMAgent -PageCombining~-not (Get-MMAgent).PageCombining
C~Performance~SSD: Disable application launch prefetch~Prefetching adds nothing on an SSD, restart needed~Disable-MMAgent -ApplicationLaunchPrefetching~Enable-MMAgent -ApplicationLaunchPrefetching~-not (Get-MMAgent).ApplicationLaunchPrefetching
R~Performance~Advanced: Disable crash dump files~No memory dump after a blue screen, saves disk space but removes crash analysis data~HKLM\SYSTEM\CurrentControlSet\Control\CrashControl~CrashDumpEnabled~D~0~7
S~Spooler~Print Spooler (only if you never print)~2
S~seclogon~Secondary Logon~3
S~WbioSrvc~Windows Biometric Service (only without Windows Hello fingerprint or face)~3
S~bthserv~Bluetooth Support Service (only if you use no Bluetooth devices)~3
S~TapiSrv~Telephony~3
S~ScDeviceEnum~Smart Card Device Enumeration Service~3
S~SCPolicySvc~Smart Card Removal Policy~3
S~jhi_service~Intel Dynamic Application Loader Host Interface~2~IntelCPU
S~LMS~Intel Management and Security Application Local Management Service~2~IntelCPU
S~AdobeARMservice~Adobe Acrobat Update Service~2
S~MozillaMaintenance~Mozilla Maintenance Service~3
A~Backup~Reset Windows Update components~Stops update services, renames SoftwareDistribution and catroot2, restarts services~#async $svc='wuauserv','bits','cryptSvc','msiserver'; foreach($s in $svc){ Stop-Service $s -Force -ErrorAction SilentlyContinue }; $ts=Get-Date -Format 'yyyyMMdd-HHmmss'; if(Test-Path "$env:SystemRoot\SoftwareDistribution"){ Rename-Item "$env:SystemRoot\SoftwareDistribution" "SoftwareDistribution.old-$ts" -ErrorAction SilentlyContinue }; if(Test-Path "$env:SystemRoot\System32\catroot2"){ Rename-Item "$env:SystemRoot\System32\catroot2" "catroot2.old-$ts" -ErrorAction SilentlyContinue }; foreach($s in $svc){ Start-Service $s -ErrorAction SilentlyContinue }; 'Windows Update components were reset. The old folders were renamed to .old and can be deleted later. Restart Windows, then check for updates again.'
A~Backup~Repair Microsoft Store~Re-registers the Store app~#async $n=0; foreach($p in @(Get-AppxPackage -AllUsers Microsoft.WindowsStore -ErrorAction SilentlyContinue)){ try{ Add-AppxPackage -DisableDevelopmentMode -Register ($p.InstallLocation+'\AppXManifest.xml') -ErrorAction Stop; $n++ }catch{} }; if($n){ 'Microsoft Store was re-registered. Restart Windows if it still does not open.' }else{ 'The Microsoft Store package could not be re-registered.' }
A~Backup~Repair Windows image (DISM RestoreHealth)~Repairs the component store, can take 10 minutes or more~#async (DISM /Online /Cleanup-Image /RestoreHealth | Out-String).Trim()
A~Hub~ParkControl~CPU and Performance. CPU core parking control~#async Hub-Install 'ParkControl' 'Bitsum.ParkControl' ''
A~Hub~Process Lasso~CPU and Performance. Automatic process priority and CPU management~#async Hub-Install 'Process Lasso' 'Bitsum.ProcessLasso' ''
A~Hub~QuickCPU~CPU and Performance. CPU tuning of parking, boost and power values~#async Hub-Install 'QuickCPU' '' 'https://coderbag.com/product/quickcpu'
A~IntelCPU~ThrottleStop~CPU and Performance. CPU throttling and voltage control~#async Hub-Install 'ThrottleStop' 'TechPowerUp.ThrottleStop' ''
A~Hub~System Informer~CPU and Performance. Advanced task manager (successor of Process Hacker)~#async Hub-Install 'System Informer' 'WinsiderSS.SystemInformer' ''
A~Hub~Process Explorer~CPU and Performance. Sysinternals advanced process viewer~#async Hub-Install 'Process Explorer' 'Microsoft.Sysinternals.ProcessExplorer' 'https://learn.microsoft.com/en-us/sysinternals/downloads/process-explorer'
A~Hub~Process Monitor~CPU and Performance. Sysinternals file, registry and process diagnostics~#async Hub-Install 'Process Monitor' 'Microsoft.Sysinternals.ProcessMonitor' 'https://learn.microsoft.com/en-us/sysinternals/downloads/procmon'
A~Hub~Autoruns~CPU and Performance. Sysinternals startup manager~#async Hub-Install 'Autoruns' 'Microsoft.Sysinternals.Autoruns' 'https://learn.microsoft.com/en-us/sysinternals/downloads/autoruns'
A~Hub~Coreinfo~CPU and Performance. Sysinternals CPU core and cache information~#async Hub-Install 'Coreinfo' '' 'https://learn.microsoft.com/en-us/sysinternals/downloads/coreinfo'
A~Hub~Bitsum Highest Performance~CPU and Performance. Power plan from Bitsum, official download page~#async Hub-Install 'Bitsum Highest Performance' '' 'https://bitsum.com/'
A~Hub~ISLC~RAM and Memory. Intelligent standby list cleaner~#async Hub-Install 'ISLC' '' 'https://www.wagnardsoft.com/'
A~Hub~Mem Reduct~RAM and Memory. Lightweight RAM cleaner~#async Hub-Install 'Mem Reduct' 'Henry++.MemReduct' 'https://github.com/henrypp/memreduct'
A~Hub~RAMMap~RAM and Memory. Sysinternals advanced RAM analysis~#async Hub-Install 'RAMMap' 'Microsoft.Sysinternals.RAMMap' 'https://learn.microsoft.com/en-us/sysinternals/downloads/rammap'
A~Hub~VMMap~RAM and Memory. Sysinternals virtual memory analysis~#async Hub-Install 'VMMap' '' 'https://learn.microsoft.com/en-us/sysinternals/downloads/vmmap'
A~Hub~Wise Memory Optimizer~RAM and Memory. RAM cleanup~#async Hub-Install 'Wise Memory Optimizer' 'WiseCleaner.WiseMemoryOptimizer' 'https://www.wisecleaner.com/wise-memory-optimizer.html'
A~Hub~MemTest86~RAM and Memory. Bootable RAM test~#async Hub-Install 'MemTest86' '' 'https://www.memtest86.com/download.htm'
A~Hub~TestMem5~RAM and Memory. RAM stability testing~#async Hub-Install 'TestMem5' '' 'https://github.com/CoolCmd/TestMem5'
A~Hub~HWiNFO~RAM and Memory. Hardware and memory monitoring~#async Hub-Install 'HWiNFO' 'REALiX.HWiNFO' ''
A~Hub~CPU-Z~RAM and Memory. CPU, board and RAM information~#async Hub-Install 'CPU-Z' 'CPUID.CPU-Z' ''
A~Hub~MSI Afterburner~GPU and Graphics. GPU tuning and monitoring~#async Hub-Install 'MSI Afterburner' 'Guru3D.Afterburner' ''
A~Hub~RivaTuner Statistics Server~GPU and Graphics. FPS overlay and frame limiter (RTSS)~#async Hub-Install 'RivaTuner Statistics Server' 'Guru3D.RTSS' ''
A~NVIDIA~NVIDIA Profile Inspector~GPU and Graphics. Hidden NVIDIA driver profile settings~#async Hub-Install 'NVIDIA Profile Inspector' 'Orbmu2k.NvidiaProfileInspector' 'https://github.com/Orbmu2k/nvidiaProfileInspector'
A~NVIDIA~NVCleanstall~GPU and Graphics. Custom NVIDIA driver installer~#async Hub-Install 'NVCleanstall' 'TechPowerUp.NVCleanstall' ''
A~Hub~GPU-Z~GPU and Graphics. GPU information and sensors~#async Hub-Install 'GPU-Z' 'TechPowerUp.GPU-Z' ''
A~Hub~FanControl~GPU and Graphics. Fan curves for all fans~#async Hub-Install 'FanControl' 'Rem0o.FanControl' ''
A~Hub~OpenRGB~GPU and Graphics. RGB control without vendor software~#async Hub-Install 'OpenRGB' '' 'https://openrgb.org/'
A~AMD~AMD Cleanup Utility~GPU and Graphics. Removes old AMD driver leftovers, official AMD page~#async Hub-Install 'AMD Cleanup Utility' '' 'https://www.amd.com/en/support/download/drivers.html'
A~Hub~Display Driver Uninstaller (DDU)~GPU and Graphics. Clean GPU driver removal~#async Hub-Install 'Display Driver Uninstaller (DDU)' '' 'https://www.wagnardsoft.com/'
A~NVIDIA~NVIDIA App~GPU and Graphics. NVIDIA driver and settings app~#async Hub-Install 'NVIDIA App' 'Nvidia.NvidiaApp' 'https://www.nvidia.com/en-us/software/nvidia-app/'
A~AMD~AMD Adrenalin~GPU and Graphics. AMD driver and GPU management, official AMD page~#async Hub-Install 'AMD Adrenalin' '' 'https://www.amd.com/en/support/download/drivers.html'
A~Hub~NetLimiter~Network and Latency. Bandwidth control per application~#async Hub-Install 'NetLimiter' '' 'https://www.netlimiter.com/'
A~Hub~GlassWire~Network and Latency. Network monitoring~#async Hub-Install 'GlassWire' 'SecureMix.GlassWire' ''
A~Hub~TCP Optimizer~Network and Latency. TCP/IP tuning, official download~#async Hub-Install 'TCP Optimizer' '' 'https://www.speedguide.net/downloads.php'
A~Hub~DNS Jumper~Network and Latency. Fast DNS switching~#async Hub-Install 'DNS Jumper' '' 'https://www.sordum.org/'
A~Hub~LatencyMon~Network and Latency. DPC and ISR latency analysis~#async Hub-Install 'LatencyMon' '' 'https://www.resplendence.com/latencymon'
A~Hub~PingPlotter~Network and Latency. Network route and latency diagnostics~#async Hub-Install 'PingPlotter' '' 'https://www.pingplotter.com/'
A~Hub~Wireshark~Network and Latency. Network packet analysis~#async Hub-Install 'Wireshark' 'WiresharkFoundation.Wireshark' ''
A~Hub~WinMTR~Network and Latency. Route and packet loss diagnostics~#async Hub-Install 'WinMTR' '' 'https://github.com/White-Tiger/WinMTR'
A~Hub~Speedtest CLI~Network and Latency. Ookla internet speed test for the command line~#async Hub-Install 'Speedtest CLI' 'Ookla.Speedtest.CLI' ''
A~Hub~OpenSpeedTest~Network and Latency. Local network speed test~#async Hub-Install 'OpenSpeedTest' '' 'https://openspeedtest.com/'
A~Hub~CapFrameX~FPS and Benchmarking. FPS and frametime benchmarking~#async Hub-Install 'CapFrameX' 'CXWorld.CapFrameX' ''
A~Hub~OCAT~FPS and Benchmarking. Frame capture and analysis~#async Hub-Install 'OCAT' '' 'https://github.com/GPUOpen-Tools/OCAT'
A~Hub~PresentMon~FPS and Benchmarking. Frame timing analysis~#async Hub-Install 'PresentMon' '' 'https://github.com/GameTechDev/PresentMon'
A~Hub~3DMark~FPS and Benchmarking. GPU and CPU benchmark~#async Hub-Install '3DMark' 'UL.3DMark' 'https://www.3dmark.com/'
A~Hub~Unigine Superposition~FPS and Benchmarking. GPU benchmark~#async Hub-Install 'Unigine Superposition' '' 'https://benchmark.unigine.com/superposition'
A~Hub~Unigine Heaven~FPS and Benchmarking. GPU benchmark~#async Hub-Install 'Unigine Heaven' '' 'https://benchmark.unigine.com/heaven'
A~Hub~FurMark~FPS and Benchmarking. GPU stress test~#async Hub-Install 'FurMark' 'Geeks3D.FurMark' 'https://geeks3d.com/furmark/'
A~Hub~Cinebench~FPS and Benchmarking. CPU and GPU benchmark~#async Hub-Install 'Cinebench' '' 'https://www.maxon.net/en/cinebench'
A~Hub~CrystalDiskMark~FPS and Benchmarking. SSD benchmark~#async Hub-Install 'CrystalDiskMark' 'CrystalDewWorld.CrystalDiskMark' ''
A~Hub~UserBenchmark~FPS and Benchmarking. Quick hardware comparison~#async Hub-Install 'UserBenchmark' '' 'https://www.userbenchmark.com/'
A~Hub~WizTree~Storage and Cleanup. Fastest disk space analyzer~#async Hub-Install 'WizTree' 'AntibodySoftware.WizTree' ''
A~Hub~TreeSize Free~Storage and Cleanup. Storage analyzer~#async Hub-Install 'TreeSize Free' 'JAMSoftware.TreeSize.Free' ''
A~Hub~CrystalDiskInfo~Storage and Cleanup. Drive health and temperature~#async Hub-Install 'CrystalDiskInfo' 'CrystalDewWorld.CrystalDiskInfo' ''
A~Hub~BleachBit~Storage and Cleanup. Junk and privacy cleaner~#async Hub-Install 'BleachBit' 'BleachBit.BleachBit' ''
A~Hub~Bulk Crap Uninstaller~Storage and Cleanup. Deep uninstaller~#async Hub-Install 'Bulk Crap Uninstaller' 'Klocman.BulkCrapUninstaller' ''
A~Hub~Revo Uninstaller~Storage and Cleanup. Advanced uninstaller~#async Hub-Install 'Revo Uninstaller' 'RevoUninstaller.RevoUninstaller' ''
A~Hub~Geek Uninstaller~Storage and Cleanup. Small program remover~#async Hub-Install 'Geek Uninstaller' 'GeekUninstaller.GeekUninstaller' ''
A~Hub~WinDirStat~Storage and Cleanup. Disk usage analyzer~#async Hub-Install 'WinDirStat' 'WinDirStat.WinDirStat' ''
A~Hub~Everything~Storage and Cleanup. Instant file search~#async Hub-Install 'Everything' 'voidtools.Everything' ''
A~Hub~PatchCleaner~Storage and Cleanup. Windows Installer cache cleanup~#async Hub-Install 'PatchCleaner' '' 'https://www.homedev.com.au/free/patchcleaner'
A~Hub~Smart Defrag~Storage and Cleanup. Drive defragmentation~#async Hub-Install 'Smart Defrag' 'IObit.SmartDefrag' ''
A~Hub~Chris Titus WinUtil~Windows Tweaking. Windows tweak script, opens the project page so you can read it first~#async Hub-Install 'Chris Titus WinUtil' '' 'https://github.com/ChrisTitusTech/winutil'
A~Hub~Win11Debloat~Windows Tweaking. Windows debloat script, opens the project page~#async Hub-Install 'Win11Debloat' '' 'https://github.com/Raphire/Win11Debloat'
A~Hub~Winhance~Windows Tweaking. Windows optimization app~#async Hub-Install 'Winhance' '' 'https://github.com/memstechtips/Winhance'
A~Hub~Winaero Tweaker~Windows Tweaking. Advanced Windows tweaks~#async Hub-Install 'Winaero Tweaker' '' 'https://winaero.com/winaero-tweaker/'
A~Hub~O&O ShutUp10++~Windows Tweaking. Privacy settings~#async Hub-Install 'O&O ShutUp10++' 'OO-Software.ShutUp10' ''
A~Hub~Sophia Script~Windows Tweaking. Advanced Windows tweaks script, opens the project page~#async Hub-Install 'Sophia Script' '' 'https://github.com/farag2/Sophia-Script-for-Windows'
A~Hub~Wintoys~Windows Tweaking. Windows system control, opens the Microsoft Store search~#async Hub-Install 'Wintoys' '' 'ms-windows-store://search/?query=Wintoys'
A~Hub~Windhawk~Windows Tweaking. Windows customization mods~#async Hub-Install 'Windhawk' 'RamenSoftware.Windhawk' ''
A~Hub~PowerToys~Windows Tweaking. Microsoft Windows utilities~#async Hub-Install 'PowerToys' 'Microsoft.PowerToys' ''
A~Hub~Nilesoft Shell~Windows Tweaking. Context menu customization~#async Hub-Install 'Nilesoft Shell' 'Nilesoft.Shell' ''
A~Hub~UniGetUI~Windows Tweaking. Package manager GUI~#async Hub-Install 'UniGetUI' 'MartiCliment.UniGetUI' 'https://github.com/marticliment/UniGetUI'
A~Hub~privacy.sexy~Windows Tweaking. Privacy and debloat scripts, opens the website~#async Hub-Install 'privacy.sexy' '' 'https://privacy.sexy/'
A~Hub~Snappy Driver Installer Origin~Drivers and Hardware. Offline driver installation~#async Hub-Install 'Snappy Driver Installer Origin' '' 'https://www.snappy-driver-installer.org/'
A~Hub~Driver Store Explorer~Drivers and Hardware. Driver store management~#async Hub-Install 'Driver Store Explorer' 'lostindark.DriverStoreExplorer' 'https://github.com/lostindark/DriverStoreExplorer'
A~Hub~Speccy~Drivers and Hardware. System information~#async Hub-Install 'Speccy' 'Piriform.Speccy' ''
A~Hub~Open Hardware Monitor~Drivers and Hardware. Hardware monitoring~#async Hub-Install 'Open Hardware Monitor' 'OpenHardwareMonitor.OpenHardwareMonitor' ''
A~Hub~Argus Monitor~Drivers and Hardware. Fan and temperature control~#async Hub-Install 'Argus Monitor' '' 'https://www.argusmonitor.com/'
A~Hub~LibreHardwareMonitor~Drivers and Hardware. Hardware sensors~#async Hub-Install 'LibreHardwareMonitor' 'LibreHardwareMonitor.LibreHardwareMonitor' ''
A~Hub~HWMonitor~Drivers and Hardware. Hardware monitoring~#async Hub-Install 'HWMonitor' 'CPUID.HWMonitor' ''
A~Hub~Razer Cortex~Gaming Utilities. Game booster~#async Hub-Install 'Razer Cortex' '' 'https://www.razer.com/cortex'
A~Hub~Lossless Scaling~Gaming Utilities. Frame generation and scaling, opens the Steam page~#async Hub-Install 'Lossless Scaling' '' 'https://store.steampowered.com/app/993090/Lossless_Scaling/'
A~Hub~Special K~Gaming Utilities. Game performance and modding~#async Hub-Install 'Special K' '' 'https://github.com/SpecialKO/SpecialK'
A~Hub~Playnite~Gaming Utilities. Game library launcher~#async Hub-Install 'Playnite' 'Playnite.Playnite' ''
A~Hub~Heroic Games Launcher~Gaming Utilities. Epic, GOG and Amazon games launcher~#async Hub-Install 'Heroic Games Launcher' 'HeroicGamesLauncher.HeroicGamesLauncher' ''
A~Hub~MSI Center~Gaming Utilities. MSI hardware control, official page~#async Hub-Install 'MSI Center' '' 'https://www.msi.com/Landing/MSI-Center'
A~Hub~Borderless Gaming~Gaming Utilities. Borderless window mode for games~#async Hub-Install 'Borderless Gaming' 'Codeusa.BorderlessGaming' ''
A~Hub~Bloxstrap~Gaming Utilities. Roblox launcher with FastFlag support~#async Hub-Install 'Bloxstrap' 'pizzaboxer.Bloxstrap' 'https://github.com/pizzaboxer/bloxstrap'
A~Hub~Tweaking.com Windows Repair~Repair and Recovery. All-in-one Windows repair~#async Hub-Install 'Tweaking.com Windows Repair' '' 'https://www.tweaking.com/content/page/windows_repair_all_in_one.html'
A~Hub~DISM++~Repair and Recovery. Windows maintenance and cleanup~#async Hub-Install 'DISM++' '' 'https://github.com/Chuyu-Team/Dism-Multi-language'
A~Hub~Rufus~Repair and Recovery. Bootable USB creator~#async Hub-Install 'Rufus' 'Rufus.Rufus' ''
A~Hub~Ventoy~Repair and Recovery. Multiboot USB~#async Hub-Install 'Ventoy' 'Ventoy.Ventoy' ''
A~Hub~Victoria~Repair and Recovery. HDD and SSD diagnostics~#async Hub-Install 'Victoria' '' 'https://hdd.by/victoria/'
A~Hub~HDDScan~Repair and Recovery. Drive diagnostics~#async Hub-Install 'HDDScan' '' 'https://hddscan.com/'
A~Hub~BlueScreenView~Repair and Recovery. Blue screen dump viewer~#async Hub-Install 'BlueScreenView' 'NirSoft.BlueScreenView' 'https://www.nirsoft.net/utils/blue_screen_view.html'
A~Hub~WhoCrashed~Repair and Recovery. Crash analysis~#async Hub-Install 'WhoCrashed' '' 'https://www.resplendence.com/whocrashed'
A~Hub~Sysinternals Suite~Repair and Recovery. All Sysinternals tools~#async Hub-Install 'Sysinternals Suite' 'Microsoft.Sysinternals.Suite' ''
A~Hub~WizFile~Utilities. Fast file search~#async Hub-Install 'WizFile' 'AntibodySoftware.WizFile' ''
A~Hub~ShareX~Utilities. Screenshots and screen recording~#async Hub-Install 'ShareX' 'ShareX.ShareX' ''
A~Hub~ScreenToGif~Utilities. Screen recording to GIF~#async Hub-Install 'ScreenToGif' 'NickeManarin.ScreenToGif' ''
A~Hub~OBS Studio~Utilities. Streaming and recording~#async Hub-Install 'OBS Studio' 'OBSProject.OBSStudio' ''
A~Hub~EarTrumpet~Utilities. Per-app audio mixer~#async Hub-Install 'EarTrumpet' 'File-New-Project.EarTrumpet' ''
A~Hub~Equalizer APO~Utilities. System-wide audio equalizer~#async Hub-Install 'Equalizer APO' '' 'https://sourceforge.net/projects/equalizerapo/'
A~Hub~FxSound~Utilities. Audio enhancement~#async Hub-Install 'FxSound' 'FxSound.FxSound' ''
A~Hub~AutoHotkey~Utilities. Automation scripting~#async Hub-Install 'AutoHotkey' 'AutoHotkey.AutoHotkey' ''
A~Hub~Flow Launcher~Utilities. Application launcher~#async Hub-Install 'Flow Launcher' 'Flow-Launcher.Flow-Launcher' ''
A~Hub~Twinkle Tray~Utilities. Monitor brightness from the tray~#async Hub-Install 'Twinkle Tray' 'xanderfrangos.twinkletray' ''
A~Hub~DisplayFusion~Utilities. Multi-monitor management~#async Hub-Install 'DisplayFusion' 'BinaryFortress.DisplayFusion' ''
A~Hub~Monitorian~Utilities. Monitor brightness control~#async Hub-Install 'Monitorian' 'emoacht.Monitorian' ''
A~Hub~G-Helper~Utilities. Laptop hardware control for ASUS ROG and TUF~#async Hub-Install 'G-Helper' 'seerge.g-helper' ''
A~Hub~Parsec~Utilities. Remote gaming~#async Hub-Install 'Parsec' 'Parsec.Parsec' ''
A~Hub~Sunshine~Utilities. Game streaming host~#async Hub-Install 'Sunshine' 'LizardByte.Sunshine' ''
A~Hub~Moonlight~Utilities. Game streaming client~#async Hub-Install 'Moonlight' 'MoonlightGameStreamingProject.Moonlight' ''
A~Hub~LocalSend~Utilities. File transfer on the local network~#async Hub-Install 'LocalSend' 'LocalSend.LocalSend' ''
C~NVIDIA~Advanced: NVIDIA keep maximum clocks (no dynamic P-states)~GPU never drops to low power states, higher idle power and heat, restart needed~GpuSet 'NVIDIA' 'DisableDynamicPstate' 1~GpuDel 'NVIDIA' 'DisableDynamicPstate'~GpuHas 'NVIDIA' 'DisableDynamicPstate' 1
C~NVIDIA~Advanced: NVIDIA prefer maximum performance in the driver~Sets the driver performance level source to fixed maximum, restart needed~GpuSet 'NVIDIA' 'PerfLevelSrc' 8738~GpuDel 'NVIDIA' 'PerfLevelSrc'~GpuHas 'NVIDIA' 'PerfLevelSrc' 8738
C~NVIDIA~Advanced: NVIDIA turn off HDCP~Removes the HDCP handshake on displays, protected 4K streaming may stop working, restart needed~GpuSet 'NVIDIA' 'RMHdcpKeyglobZero' 1~GpuDel 'NVIDIA' 'RMHdcpKeyglobZero'~GpuHas 'NVIDIA' 'RMHdcpKeyglobZero' 1
C~NVIDIA~Advanced: NVIDIA turn off HDMI and DisplayPort audio device~Fewer audio devices and interrupts, monitor speakers stop working~$d=@(Get-PnpDevice -FriendlyName 'NVIDIA High Definition Audio*' -ErrorAction SilentlyContinue); if(-not $d.Count){ throw 'No NVIDIA audio device was found' }; $d | Disable-PnpDevice -Confirm:$false~Get-PnpDevice -FriendlyName 'NVIDIA High Definition Audio*' -ErrorAction SilentlyContinue | Enable-PnpDevice -Confirm:$false~$d=@(Get-PnpDevice -FriendlyName 'NVIDIA High Definition Audio*' -ErrorAction SilentlyContinue); ($d.Count -gt 0) -and (@($d | Where-Object { $_.Status -eq 'OK' }).Count -eq 0)
C~NVIDIA~Advanced: NVIDIA turn off USB-C and VirtualLink devices~Disables the extra USB controller of RTX 20 and 30 cards, USB-C video port stops working~$d=@(Get-PnpDevice -FriendlyName 'NVIDIA USB*' -ErrorAction SilentlyContinue); if(-not $d.Count){ throw 'No NVIDIA USB device was found' }; $d | Disable-PnpDevice -Confirm:$false~Get-PnpDevice -FriendlyName 'NVIDIA USB*' -ErrorAction SilentlyContinue | Enable-PnpDevice -Confirm:$false~$d=@(Get-PnpDevice -FriendlyName 'NVIDIA USB*' -ErrorAction SilentlyContinue); ($d.Count -gt 0) -and (@($d | Where-Object { $_.Status -eq 'OK' }).Count -eq 0)
C~NVIDIA~Advanced: NVIDIA raise power limit to maximum~Uses nvidia-smi to allow the highest power the card supports, more heat and noise~$m=@(nvidia-smi --query-gpu=power.max_limit --format=csv,noheader,nounits)[0]; $d=@(nvidia-smi --query-gpu=power.default_limit --format=csv,noheader,nounits)[0]; if(-not $m){ throw 'nvidia-smi is not available' }; $m=[int][double]($m.Trim()); $d=[int][double]($d.Trim()); $k='HKLM:\SOFTWARE\ObsidianOptimizer'; if(-not (Test-Path $k)){ [void](New-Item $k -Force) }; if($null -eq (Get-ItemProperty $k -Name NvDefaultPl -ErrorAction SilentlyContinue).NvDefaultPl){ [void](New-ItemProperty $k -Name NvDefaultPl -Value ([string]$d) -PropertyType String -Force) }; nvidia-smi -pl $m | Out-Null; if($LASTEXITCODE -ne 0){ throw 'This GPU does not allow changing the power limit' }~$k='HKLM:\SOFTWARE\ObsidianOptimizer'; $d=(Get-ItemProperty $k -Name NvDefaultPl -ErrorAction SilentlyContinue).NvDefaultPl; if(-not $d){ throw 'The original power limit was not saved' }; nvidia-smi -pl ([int]$d) | Out-Null; Remove-ItemProperty $k -Name NvDefaultPl -ErrorAction SilentlyContinue~try{ $m=[int][double](@(nvidia-smi --query-gpu=power.max_limit --format=csv,noheader,nounits)[0].Trim()); $c=[int][double](@(nvidia-smi --query-gpu=power.limit --format=csv,noheader,nounits)[0].Trim()); ($m -gt 0) -and ($c -ge $m) -and ($null -ne (Get-ItemProperty 'HKLM:\SOFTWARE\ObsidianOptimizer' -Name NvDefaultPl -ErrorAction SilentlyContinue).NvDefaultPl) }catch{ $false }
C~NVIDIA~Advanced: NVIDIA lock GPU clock to maximum~Uses nvidia-smi to hold the highest boost clock until restart, much more heat and power~$m=@(nvidia-smi --query-gpu=clocks.max.graphics --format=csv,noheader,nounits)[0]; if(-not $m){ throw 'nvidia-smi is not available' }; $m=[int][double]($m.Trim()); nvidia-smi -lgc "$m,$m" | Out-Null; if($LASTEXITCODE -ne 0){ throw 'This GPU or driver does not allow locking the clock' }; $k='HKLM:\SOFTWARE\ObsidianOptimizer'; if(-not (Test-Path $k)){ [void](New-Item $k -Force) }; [void](New-ItemProperty $k -Name NvClockLock -Value 1 -PropertyType DWord -Force)~nvidia-smi -rgc | Out-Null; Remove-ItemProperty 'HKLM:\SOFTWARE\ObsidianOptimizer' -Name NvClockLock -ErrorAction SilentlyContinue~(Get-ItemProperty 'HKLM:\SOFTWARE\ObsidianOptimizer' -Name NvClockLock -ErrorAction SilentlyContinue).NvClockLock -eq 1
S~NvStreamSvc~NVIDIA GameStream Service~2~NVIDIA
C~AMD~Advanced: AMD keep GPU core clock awake (no deep sleep)~Radeon core clock does not use its deepest idle state, more idle power, restart needed~GpuSet 'AMD|Advanced Micro|Radeon' 'PP_SclkDeepSleepDisable' 1~GpuDel 'AMD|Advanced Micro|Radeon' 'PP_SclkDeepSleepDisable'~GpuHas 'AMD|Advanced Micro|Radeon' 'PP_SclkDeepSleepDisable' 1
C~AMD~Advanced: AMD turn off HDMI and DisplayPort audio device~Fewer audio devices and interrupts, monitor speakers stop working~$d=@(Get-PnpDevice -FriendlyName 'AMD High Definition Audio*' -ErrorAction SilentlyContinue); if(-not $d.Count){ throw 'No AMD audio device was found' }; $d | Disable-PnpDevice -Confirm:$false~Get-PnpDevice -FriendlyName 'AMD High Definition Audio*' -ErrorAction SilentlyContinue | Enable-PnpDevice -Confirm:$false~$d=@(Get-PnpDevice -FriendlyName 'AMD High Definition Audio*' -ErrorAction SilentlyContinue); ($d.Count -gt 0) -and (@($d | Where-Object { $_.Status -eq 'OK' }).Count -eq 0)
C~IntelCPU~Speed Shift: favor performance~Energy performance preference 0 on AC power, the CPU picks high clocks quickly (works on any CPU with hardware P-states)~Pw-Apply '36687f9e-e3a5-4dbf-b1dc-15eb381c6863' 0~Pw-Revert '36687f9e-e3a5-4dbf-b1dc-15eb381c6863'~Pw-On '36687f9e-e3a5-4dbf-b1dc-15eb381c6863' 0
C~IntelCPU~Speed Shift: favor performance on efficiency cores~Same setting for the efficiency core class of hybrid CPUs (12th generation and newer)~Pw-Apply '36687f9e-e3a5-4dbf-b1dc-15eb381c6864' 0~Pw-Revert '36687f9e-e3a5-4dbf-b1dc-15eb381c6864'~Pw-On '36687f9e-e3a5-4dbf-b1dc-15eb381c6864' 0
C~IntelCPU~Autonomous frequency control on~Lets the CPU hardware choose frequency itself on AC power~Pw-Apply '8baa4a8a-14c6-4451-8e8b-14bdbd197537' 1~Pw-Revert '8baa4a8a-14c6-4451-8e8b-14bdbd197537'~Pw-On '8baa4a8a-14c6-4451-8e8b-14bdbd197537' 1
C~IntelCPU~Short autonomous activity window~Hardware frequency control reacts within 1 ms on AC power~Pw-Apply 'cfeda3d0-7697-4566-a922-a9086cd49dfa' 1000~Pw-Revert 'cfeda3d0-7697-4566-a922-a9086cd49dfa'~Pw-On 'cfeda3d0-7697-4566-a922-a9086cd49dfa' 1000
C~IntelCPU~Hybrid: prefer performance cores for all threads~Windows scheduler policy for hybrid CPUs on AC power~Pw-Apply '93b8b6dc-0698-4d1c-9ee4-0644e900c85d' 2~Pw-Revert '93b8b6dc-0698-4d1c-9ee4-0644e900c85d'~Pw-On '93b8b6dc-0698-4d1c-9ee4-0644e900c85d' 2
C~IntelCPU~Hybrid: prefer performance cores for short threads~Windows scheduler policy for short running threads on hybrid CPUs on AC power~Pw-Apply 'bae08b81-2d5e-4688-ad6a-13243356654b' 2~Pw-Revert 'bae08b81-2d5e-4688-ad6a-13243356654b'~Pw-On 'bae08b81-2d5e-4688-ad6a-13243356654b' 2
C~IntelCPU~Faster clock response check~Checks load every 5 ms instead of the plan default on AC power~Pw-Apply '4d2b0152-7d5c-498b-88e2-34345392a2c5' 5~Pw-Revert '4d2b0152-7d5c-498b-88e2-34345392a2c5'~Pw-On '4d2b0152-7d5c-498b-88e2-34345392a2c5' 5
C~IntelCPU~Active cooling policy~Fan speeds up before the CPU throttles on AC power~Pw-Apply '94d3a615-a899-4ac5-ae2b-e4d8f634367f' 1~Pw-Revert '94d3a615-a899-4ac5-ae2b-e4d8f634367f'~Pw-On '94d3a615-a899-4ac5-ae2b-e4d8f634367f' 1
S~DSAService~Intel Driver and Support Assistant~2~IntelCPU
S~DSAUpdateService~Intel Driver and Support Assistant Updater~2~IntelCPU
S~SystemUsageReportSvc_QUEENCREEK~Intel System Usage Report~2~IntelCPU
A~IntelCPU~Intel Driver and Support Assistant~Intel official driver updater~#async Hub-Install 'Intel Driver and Support Assistant' 'Intel.IntelDriverAndSupportAssistant' 'https://www.intel.com/content/www/us/en/support/detect.html'
A~IntelCPU~Intel Extreme Tuning Utility~Intel XTU for tuning and stress testing~#async Hub-Install 'Intel Extreme Tuning Utility' '' 'https://www.intel.com/content/www/us/en/download/17881/intel-extreme-tuning-utility-intel-xtu.html'
C~AMDCPU~Ryzen: Core Performance Boost aggressive~Boost mode 2 on AC power, the same setting the AMD Ryzen power plans use (works on any CPU with boost)~Pw-Apply 'be337238-0d82-4146-a960-4f3749d470c7' 2~Pw-Revert 'be337238-0d82-4146-a960-4f3749d470c7'~Pw-On 'be337238-0d82-4146-a960-4f3749d470c7' 2
C~AMDCPU~Ryzen: boost policy 100 percent~Allows the highest boost on AC power~Pw-Apply '45bcc044-d885-43e2-8605-ee0ec6e96b59' 100~Pw-Revert '45bcc044-d885-43e2-8605-ee0ec6e96b59'~Pw-On '45bcc044-d885-43e2-8605-ee0ec6e96b59' 100
C~AMDCPU~Ryzen: keep all cores unparked~Minimum unparked cores 100 percent on AC power~Pw-Apply '0cc5b647-c1df-4637-891a-dec35c318583' 100~Pw-Revert '0cc5b647-c1df-4637-891a-dec35c318583'~Pw-On '0cc5b647-c1df-4637-891a-dec35c318583' 100
C~AMDCPU~Ryzen: unpark cores quickly~Core parking increase time 1 ms on AC power~Pw-Apply '2ddd5a84-5a71-437e-912a-db0b8c788732' 1~Pw-Revert '2ddd5a84-5a71-437e-912a-db0b8c788732'~Pw-On '2ddd5a84-5a71-437e-912a-db0b8c788732' 1
C~AMDCPU~Ryzen: park cores slowly~Core parking decrease time 100 ms on AC power~Pw-Apply 'dfd10d17-d5eb-45dd-877a-9a34ddd15c82' 100~Pw-Revert 'dfd10d17-d5eb-45dd-877a-9a34ddd15c82'~Pw-On 'dfd10d17-d5eb-45dd-877a-9a34ddd15c82' 100
C~AMDCPU~Ryzen: clock increase policy rocket~Frequency jumps straight to the highest step on AC power~Pw-Apply '465e1f50-b610-473a-ab58-00d1077dc418' 2~Pw-Revert '465e1f50-b610-473a-ab58-00d1077dc418'~Pw-On '465e1f50-b610-473a-ab58-00d1077dc418' 2
C~AMDCPU~Ryzen: clock increase threshold 30 percent~Raises clocks earlier under load on AC power~Pw-Apply '06cadf0e-64ed-448a-8927-ce7bf90eb35d' 30~Pw-Revert '06cadf0e-64ed-448a-8927-ce7bf90eb35d'~Pw-On '06cadf0e-64ed-448a-8927-ce7bf90eb35d' 30
C~AMDCPU~Ryzen: clock increase after one interval~Raises clocks after a single check on AC power~Pw-Apply '984cf492-3bed-4488-a8f9-4286c97bf5aa' 1~Pw-Revert '984cf492-3bed-4488-a8f9-4286c97bf5aa'~Pw-On '984cf492-3bed-4488-a8f9-4286c97bf5aa' 1
A~AMDCPU~AMD Ryzen Master~Official Ryzen tuning tool, opens the AMD page~#async Hub-Install 'AMD Ryzen Master' '' 'https://www.amd.com/en/products/software/ryzen-master.html'
A~AMDCPU~ZenTimings~Shows RAM timings and Infinity Fabric clocks~#async Hub-Install 'ZenTimings' '' 'https://github.com/irusanov/ZenTimings'
A~AMDCPU~Ryzen SMU Debug Tool~Per core Curve Optimizer and PBO inspection~#async Hub-Install 'Ryzen SMU Debug Tool' '' 'https://github.com/irusanov/SMUDebugTool'
A~AMDCPU~CoreCycler~Per core stability test for Curve Optimizer~#async Hub-Install 'CoreCycler' '' 'https://github.com/sp00n/corecycler'
A~AMDCPU~AMD Chipset Drivers~Installs the Ryzen power plans and chipset drivers, opens the AMD page~#async Hub-Install 'AMD Chipset Drivers' '' 'https://www.amd.com/en/support/download/drivers.html'
R~Graphics~Stop Windows searching Windows Update for drivers~Windows no longer fetches graphics drivers on its own~HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching~SearchOrderConfig~D~0~1
'@

# ---------------- catalog layout: tweaks keep their stable id, only the page they are shown on is decided here
$CatRx=@(
 @('*','^(Edge|Chrome|Brave|Firefox):','Browsers'),
 @('Gaming','(?i)sticky|filter keys|toggle keys|mouse|pointer|keyboard|input subsystem','Input'),
 @('Latency','.','Input'),
 @('Performance','(?i)^games ','Gaming'),
 @('Performance','(?i)network','Network'),
 @('Performance','(?i)timer|tick|hpet|platform clock','Input'),
 @('Performance','(?i)animation|fade|shadow|transparen|visual effects|aero|peek','Visuals'),
 @('Performance','(?i)folder|autoplay|onedrive','Shell'),
 @('Performance','(?i)memory|paging|prefetch|superfetch|ntfs|cache|ssd|hdd|low ram|combining|pool|compress|commit|fault tolerant|crash dump|8\.3|last access|trim|pagefile','Memory'),
 @('Performance','.','System'),
 @('Interface','(?i)dark mode|wallpaper|animation|fade|shadow|transparen|visual effect|feedback|aero|peek|blur|acrylic|smooth|font|cursor','Visuals'),
 @('Interface','.','Shell'),
 @('Storage','.','Memory'),
 @('Privacy','(?i)^block apps from','Permissions'),
 @('Debloat','(?i)explorer|taskbar|context menu|widget','Shell','^[RC]$'),
 @('Debloat','(?i)suggest|promot|advert|tips|recommend|consumer|spotlight|welcome|content delivery|sponsored|reward|nag','Privacy','^[RC]$')
)
$EssNames=@('Ultimate Performance plan','Disable USB selective suspend','Disable PCIe link power saving','Processor minimum 100 percent','Disable adapter power saving','Disable Game DVR','Disable background capture','Enable Game Mode','Disable mouse acceleration','Windowed game optimizations','Foreground priority boost','Multimedia responsiveness','Remove network throttling','Disable power throttling','Disable background apps','Honor timer resolution requests','Faster service shutdown','Auto-end hung tasks','Disable Nagle''s algorithm','Disable telemetry','Stop silent app installs','Disable Connected User Experiences and Telemetry')
function Map-Cat($t){ foreach($r in $CatRx){ if(($r[0] -eq '*' -or $r[0] -eq $t.Cat) -and $t.Name -match $r[1]){ if($r.Count -gt 3 -and $t.Type -notmatch $r[3]){ continue }; return $r[2] } }; $t.Cat }
$CatLabel=@{Wifi='Wi-Fi Booster';AppDebloat='App Debloat';Inspector='System Inspector';Presets='Game Presets';Turbo='Turbo Mode';Essentials='Essentials';Gaming='Gaming & FPS';Graphics='Graphics & Display';NVIDIA='NVIDIA GPU';AMD='AMD GPU';IntelCPU='Intel CPU';AMDCPU='AMD CPU';CPU='CPU Power Plans';Power='Power & Sleep';System='System Speed';Memory='Memory & Storage';Network='Network & Ping';Input='Input & Latency';Audio='Audio';Visuals='Visual Effects';Shell='Explorer & Windows UI';Privacy='Privacy & Telemetry';Permissions='App Permissions';Browsers='Browsers';Debloat='Debloat';Services='Services';Tasks='Scheduled Tasks';Cleanup='Cleaner';Apps='Discord & Spotify';Booster='Game Booster';OldPC='Old PC Booster';Startup='Startup';Processes='Processes';Tools='Tools';Hub='App Hub';Backup='Backup & Repair'}
$Tw=New-Object System.Collections.ArrayList
foreach($ln in ($Data -split "`r?`n")){
  if(-not $ln.Trim()){continue}
  $p=$ln.Split('~')
  $t=[ordered]@{Id='';Type=$p[0];Cat='';Name='';Desc='';P=@();Want=$false;Cur=$false}
  if($p[0] -eq 'R'){ $t.Cat=$p[1];$t.Name=$p[2];$t.Desc=$p[3];$t.P=@($p[4],$p[5],$p[6],$p[7],$p[8]) }
  elseif($p[0] -eq 'S'){ $t.Cat='Services'; if($p.Count -gt 4 -and $p[4]){ $t.Cat=$p[4] }; $t.Name='Disable '+$p[2];$t.Desc="Sets the $($p[1]) service to Disabled";$t.P=@("HKLM\SYSTEM\CurrentControlSet\Services\$($p[1])",'Start','D','4',$p[3],$p[1]) }
  elseif($p[0] -eq 'T'){ $t.Cat='Tasks'; if($p.Count -gt 2 -and $p[2]){ $t.Cat=$p[2] }; $q=$p[1] -split '\\'; $t.Name='Disable '+$(if($q.Count -gt 2){ $q[-2]+' / '+$q[-1] }else{ $q[-1] });$t.Desc="Disables scheduled task $($p[1])";$t.P=@($p[1]) }
  elseif($p[0] -eq 'C'){ $t.Cat=$p[1];$t.Name=$p[2];$t.Desc=$p[3];$t.P=@($p[4],$p[5],$p[6]) }
  elseif($p[0] -eq 'A'){ $t.Cat=$p[1];$t.Name=$p[2];$t.Desc=$p[3];$t.P=@($p[4]) }
  $t.Id="$($t.Type)/$($t.Cat)/$($t.Name)"; $t.Cat=Map-Cat $t
  [void]$Tw.Add([pscustomobject]$t)
}

# ---------------------------------------------------------------- ENGINE
function Wlog($m){ try{ Add-Content -Path $LogFile -Value ("{0} {1}" -f (Get-Date -Format s),$m) }catch{} }
function IsOn($t){
  if($t.Type -eq 'R' -or $t.Type -eq 'S'){ $v=RegGet $t.P[0] $t.P[1]; return ($null -ne $v -and [string]$v -eq $t.P[3]) }
  if($t.Type -eq 'T'){ return ($TaskMap[$t.P[0]] -eq 'Disabled') }
  if($t.Type -eq 'C'){ if($t.P[2]){ try{ return [bool](Invoke-Expression $t.P[2]) }catch{ return $false } }else{ return $Snap.ContainsKey($t.Id) } }
  $false
}
function Test-Denied($m){ [bool]("$m" -match 'denied|Zugriff|0x80070005|Requested registry access|not authorized|UnauthorizedAccess|PermissionDenied') }
function Invoke-AsSystem($code){
  $id='ObsSys'+[Guid]::NewGuid().ToString('N').Substring(0,8); $f="$AppDir\$id.ps1"; $o="$AppDir\$id.out"
  try{
    $body="try{ $code; 'OK' | Set-Content -LiteralPath '$o' }catch{ ('ERR '+`$_.Exception.Message) | Set-Content -LiteralPath '$o' }"
    Set-Content -LiteralPath $f -Value $body -Encoding ASCII
    $act=New-ScheduledTaskAction -Execute 'powershell.exe' -Argument "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$f`""
    $pr=New-ScheduledTaskPrincipal -UserId 'SYSTEM' -LogonType ServiceAccount -RunLevel Highest
    [void](Register-ScheduledTask -TaskName $id -Action $act -Principal $pr -Force)
    Start-ScheduledTask -TaskName $id
    $t0=Get-Date; while(-not (Test-Path -LiteralPath $o) -and ((Get-Date)-$t0).TotalSeconds -lt 40){ Start-Sleep -Milliseconds 300 }
    if(Test-Path -LiteralPath $o){ $r=(Get-Content -LiteralPath $o -Raw).Trim(); if($r -eq 'OK'){ return $null }; return ($r -replace '^ERR ','') }
    return 'the system helper did not finish in time'
  }finally{ Unregister-ScheduledTask -TaskName $id -Confirm:$false -ErrorAction SilentlyContinue; Remove-Item -LiteralPath $f,$o -Force -ErrorAction SilentlyContinue }
}
function RegSetX($k,$n,$v,$ty){
  try{ RegSet $k $n $v $ty }
  catch{
    if(Test-Denied $_.Exception.Message){
      $nn=($n -replace "'","''"); if($ty -eq 'D'){ $val=[string][int]$v; $tp='DWord' }else{ $val="'"+(([string]$v) -replace "'","''")+"'"; $tp='String' }
      $r=Invoke-AsSystem ("`$p='"+(PK $k)+"'; if(-not (Test-Path -LiteralPath `$p)){ New-Item -Path `$p -Force | Out-Null }; Set-ItemProperty -LiteralPath `$p -Name '$nn' -Value $val -Type $tp -Force -ErrorAction Stop")
      if($r){ throw "Windows protects this key ($r)" }
    }else{ throw }
  }
}
function RegDelX($k,$n){
  if($null -eq (RegGet $k $n)){ return }
  try{ Remove-ItemProperty -LiteralPath (PK $k) -Name $n -Force -ErrorAction Stop }
  catch{
    if(Test-Denied $_.Exception.Message){ $r=Invoke-AsSystem ("Remove-ItemProperty -LiteralPath '"+(PK $k)+"' -Name '"+($n -replace "'","''")+"' -Force -ErrorAction Stop"); if($r){ throw "Windows protects this key ($r)" } }else{ throw }
  }
}
function SvcCfg($s,$m){
  sc.exe config $s start= $m | Out-Null
  if($LASTEXITCODE -ne 0){
    if($LASTEXITCODE -eq 5){ $r=Invoke-AsSystem "sc.exe config '$s' start= $m | Out-Null; if(`$LASTEXITCODE -ne 0){ throw 'sc failed' }"; if($r){ throw "Windows protects this service ($r)" } }
    else{ throw "sc config failed (code $LASTEXITCODE)" }
  }
}
function TaskSet($path,$enable){
  if($enable){ $sw='/ENABLE' }else{ $sw='/DISABLE' }
  schtasks.exe /Change /TN $path $sw | Out-Null
  if($LASTEXITCODE -ne 0){
    $r=Invoke-AsSystem "schtasks.exe /Change /TN '$path' $sw | Out-Null; if(`$LASTEXITCODE -ne 0){ throw 'schtasks failed' }"
    if($r){ throw "Windows protects this task ($r)" }
  }
}
function Refresh-Task($t){ try{ $p=$t.P[0]; $ix=$p.LastIndexOf('\'); $x=Get-ScheduledTask -TaskPath ($p.Substring(0,$ix+1)) -TaskName ($p.Substring($ix+1)) -ErrorAction Stop; $TaskMap[$p]=[string]$x.State }catch{} }
function Run-Cmd($cmd){
  $global:LASTEXITCODE=0
  Invoke-Expression $cmd | Out-Null
  if($LASTEXITCODE -ne 0 -and $cmd -notmatch 'deletevalue|powercfg -delete|icacls'){ throw "the command returned error code $LASTEXITCODE" }
}
function Do-Apply($t){
  $ErrorActionPreference='Stop'
  if($t.Type -eq 'R' -or $t.Type -eq 'S'){
    if(-not $Snap.ContainsKey($t.Id)){ $o=RegGet $t.P[0] $t.P[1]; if($null -eq $o){$Snap[$t.Id]='<absent>'}else{$Snap[$t.Id]=$o} }
    if($t.Type -eq 'S'){ SvcCfg $t.P[5] 'disabled'; Stop-Service -Name $t.P[5] -Force -ErrorAction SilentlyContinue }
    else{ RegSetX $t.P[0] $t.P[1] $t.P[3] $t.P[2] }
  }elseif($t.Type -eq 'T'){ TaskSet $t.P[0] $false }
  elseif($t.Type -eq 'C'){ Run-Cmd $t.P[0]; $Snap[$t.Id]=1 }
  Save-Snap
}
function Do-Revert($t){
  $ErrorActionPreference='Stop'
  if($t.Type -eq 'S'){
    $o=$t.P[4]; if($Snap.ContainsKey($t.Id)){ $o=$Snap[$t.Id] }
    $m='demand'
    switch([int]$o){ 0{$m='boot'} 1{$m='system'} 2{ if((RegGet $t.P[0] 'DelayedAutostart') -eq 1){$m='delayed-auto'}else{$m='auto'} } 4{$m='disabled'} }
    SvcCfg $t.P[5] $m
  }elseif($t.Type -eq 'R'){
    if($Snap.ContainsKey($t.Id)){ $o=$Snap[$t.Id]; if([string]$o -eq '<absent>'){ RegDelX $t.P[0] $t.P[1] }else{ RegSetX $t.P[0] $t.P[1] $o $t.P[2] } }
    elseif($t.P[4] -eq 'X'){ RegDelX $t.P[0] $t.P[1] }else{ RegSetX $t.P[0] $t.P[1] $t.P[4] $t.P[2] }
  }elseif($t.Type -eq 'T'){ TaskSet $t.P[0] $true }
  elseif($t.Type -eq 'C'){ Run-Cmd $t.P[1] }
  if($Snap.ContainsKey($t.Id)){ $Snap.Remove($t.Id) }
  Save-Snap
}
# hardware and app specific tweaks are hidden when they cannot work on this PC
$GpuText=''; $FeatSet=$null; $HwDisk=''; $HwRamGB=0; $HwCores=0; $HwBuild=0; $HwText=''
function Hw-Text{
  if($HwBuild -ge 22000){ $os='Windows 11' }else{ $os='Windows 10' }
  if($HwDisk){ $dk="$HwDisk" }else{ $dk='of unknown type' }
  $script:HwText="Detected: $HwRamGB GB RAM, $HwCores CPU threads, system drive $dk, $os (build $HwBuild). Tweaks that do not fit this PC are hidden."
}
function Detect-Hw{
  $hf="$AppDir\hw.json"
  try{ if((Test-Path -LiteralPath $hf) -and ((Get-Date)-(Get-Item -LiteralPath $hf).LastWriteTime).TotalHours -lt 12){ $j=Get-Content -LiteralPath $hf -Raw | ConvertFrom-Json; if($j.Ram -and $j.Build -and $j.Cpu){ $script:HwRamGB=[double]$j.Ram; $script:HwCores=[int]$j.Cores; $script:HwBuild=[int]$j.Build; $script:HwDisk=[string]$j.Disk; $script:GpuText=[string]$j.Gpu; $script:CpuText=[string]$j.Cpu; Hw-Text; return } } }catch{}
  try{ $script:HwRamGB=[Math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB,1) }catch{}
  try{ $pr=@(Get-CimInstance Win32_Processor); $script:HwCores=[int](@($pr | Measure-Object NumberOfLogicalProcessors -Sum).Sum); $script:CpuText=[string]$pr[0].Name }catch{}
  try{ $script:HwBuild=[int](Get-CimInstance Win32_OperatingSystem).BuildNumber }catch{}
  try{ $script:GpuText=((Get-CimInstance Win32_VideoController | ForEach-Object { $_.Name }) -join ' ') }catch{}
  $mt=''; try{ $d=$env:SystemDrive.TrimEnd(':'); $mt=[string](Get-Partition -DriveLetter $d -ErrorAction Stop | Get-Disk -ErrorAction Stop | Get-PhysicalDisk -ErrorAction Stop).MediaType }catch{}
  if($mt -ne 'HDD' -and $mt -ne 'SSD'){ $mt='' }; $script:HwDisk=$mt
  try{ @{Ram=$HwRamGB;Cores=$HwCores;Build=$HwBuild;Disk=$HwDisk;Gpu=$GpuText;Cpu=$CpuText} | ConvertTo-Json | Set-Content -LiteralPath $hf -Encoding ASCII }catch{}
  Hw-Text
}
function Avail($t){
  $n=$t.Name
  if($n -like 'HDD:*' -and $HwDisk -eq 'SSD'){ return $false }
  if($n -like 'SSD:*' -and $HwDisk -eq 'HDD'){ return $false }
  if($n -like 'Low RAM:*' -and $HwRamGB -gt 8){ return $false }
  if($n -like 'Win10:*' -and $HwBuild -ge 22000){ return $false }
  if(@('NVIDIA','AMD','IntelCPU','AMDCPU') -contains $t.Cat){ if($t.Type -eq 'C' -and $FeatSet -and $t.P[0] -match '-FeatureName\s+(\S+)'){ return $false }; return $true }
  if($n -match '^(Disable )?AMD' -and $t.Cat -ne 'AMDCPU' -and $GpuText -notmatch 'AMD|Radeon|Advanced Micro'){ return $false }
  if($n -match '^(Disable )?NVIDIA' -and $GpuText -notmatch 'NVIDIA'){ return $false }
  if($n -match '^Intel graphics' -and $GpuText -notmatch 'Intel'){ return $false }
  if($n -like 'Discord:*' -and -not (Test-Path "$env:APPDATA\discord\settings.json")){ return $false }
  if($n -like 'Spotify:*' -and -not (Test-Path "$env:APPDATA\Spotify\prefs")){ return $false }
  if($t.Type -eq 'C' -and $FeatSet -and $t.P[0] -match '-FeatureName\s+(\S+)'){ if($FeatSet -notcontains $Matches[1]){ return $false } }
  $true
}
function Start-FeatureScan{
  $f="$AppDir\features.txt"
  if((Test-Path $f) -and ((Get-Date)-(Get-Item $f).LastWriteTime).TotalDays -lt 7){ return }
  $rs=[runspacefactory]::CreateRunspace(); $rs.Open(); $rs.SessionStateProxy.SetVariable('F',$f)
  $ps=[powershell]::Create(); $ps.Runspace=$rs
  [void]$ps.AddScript({ try{ Get-WindowsOptionalFeature -Online -ErrorAction Stop | ForEach-Object { $_.FeatureName } | Set-Content -LiteralPath $F -Encoding ASCII }catch{} })
  [void]$ps.BeginInvoke()
}
function Make-RP{ if($RPDone){return}; try{ Enable-ComputerRestore -Drive "$env:SystemDrive\" -ErrorAction SilentlyContinue; Checkpoint-Computer -Description 'Obsidian Optimizer' -RestorePointType MODIFY_SETTINGS -WarningAction SilentlyContinue -ErrorAction Stop; Wlog 'Restore point created' }catch{ Wlog "Restore point skipped: $($_.Exception.Message)" }; $script:RPDone=$true }
# ---------------- graphics driver and power plan helpers
function GpuKeys($rx){ $b='HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}'; @(Get-ChildItem $b -ErrorAction SilentlyContinue | Where-Object { if($_.PSChildName -notmatch '^\d{4}$'){ return $false }; $p=Get-ItemProperty -LiteralPath $_.PSPath -ErrorAction SilentlyContinue; ("$($p.DriverDesc) $($p.ProviderName)" -match $rx) }) }
function GpuSet($rx,$n,$v){ $k=@(GpuKeys $rx); if(-not $k.Count){ throw 'No matching graphics driver was found' }; foreach($x in $k){ [void](New-ItemProperty -LiteralPath $x.PSPath -Name $n -Value $v -PropertyType DWord -Force) } }
function GpuDel($rx,$n){ foreach($x in @(GpuKeys $rx)){ Remove-ItemProperty -LiteralPath $x.PSPath -Name $n -ErrorAction SilentlyContinue } }
function GpuHas($rx,$n,$v){ $k=@(GpuKeys $rx); ($k.Count -gt 0) -and (@($k | Where-Object { (Get-ItemProperty -LiteralPath $_.PSPath -ErrorAction SilentlyContinue).$n -eq $v }).Count -gt 0) }
$PwSub='54533251-82be-4824-96c1-47b60b740d00'; $PwMap=@{}; $PwKey='HKLM:\SOFTWARE\ObsidianOptimizer\Power'
function Pw-Map{
  $m=@{}
  try{
    $cur=$null; $hx=@()
    foreach($l in @(powercfg /qh SCHEME_CURRENT $PwSub)){
      if($l -match '([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})'){ if($cur -and $hx.Count -ge 2){ $m[$cur]=$hx[$hx.Count-2] }; $cur=$Matches[1].ToLower(); $hx=@() }
      elseif($l -match '0x([0-9a-fA-F]{8})\s*$'){ $hx+=[Convert]::ToInt64($Matches[1],16) }
    }
    if($cur -and $hx.Count -ge 2){ $m[$cur]=$hx[$hx.Count-2] }
  }catch{}
  $m
}
function Pw-Idx($set){ $s=$set.ToLower(); if(-not $script:PwMap.ContainsKey($s)){ $script:PwMap=Pw-Map }; if($script:PwMap.ContainsKey($s)){ return $script:PwMap[$s] }; $null }
function Pw-On($set,$val){ $c=Pw-Idx $set; ($null -ne $c) -and ([int64]$c -eq [int64]$val) }
function Pw-Apply($set,$val){
  $c=Pw-Idx $set; if($null -eq $c){ throw 'This power setting is not supported on this PC' }
  if(-not (Test-Path $PwKey)){ [void](New-Item $PwKey -Force) }
  if($null -eq (Get-ItemProperty $PwKey -Name $set -ErrorAction SilentlyContinue).$set){ [void](New-ItemProperty $PwKey -Name $set -Value ([string]$c) -PropertyType String -Force) }
  powercfg /setacvalueindex SCHEME_CURRENT $PwSub $set $val | Out-Null; if($LASTEXITCODE -ne 0){ throw 'powercfg refused this value' }
  powercfg /setactive SCHEME_CURRENT | Out-Null; $script:PwMap=Pw-Map
}
function Pw-Revert($set){
  $s=(Get-ItemProperty $PwKey -Name $set -ErrorAction SilentlyContinue).$set
  if($null -eq $s){ throw 'The original value was not saved' }
  powercfg /setacvalueindex SCHEME_CURRENT $PwSub $set ([int64]$s) | Out-Null; powercfg /setactive SCHEME_CURRENT | Out-Null
  Remove-ItemProperty $PwKey -Name $set -ErrorAction SilentlyContinue; $script:PwMap=Pw-Map
}
function Eval-CParallel($items){
  $res=@{}
  try{
    if($items.Count -lt 6){ return $res }
    $pool=[runspacefactory]::CreateRunspacePool(1,6); $pool.Open(); $jobs=@()
    foreach($t in $items){ $ps=[powershell]::Create(); $ps.RunspacePool=$pool; [void]$ps.AddScript('param($c) $ErrorActionPreference=''Stop''; try{ [bool](Invoke-Expression $c) }catch{ $null }').AddArgument($t.P[2]); $jobs+=@{T=$t;PS=$ps;H=$ps.BeginInvoke()} }
    foreach($j in $jobs){ try{ $r=@($j.PS.EndInvoke($j.H)); if($r.Count -eq 1 -and $null -ne $r[0]){ $res[$j.T.Id]=[bool]$r[0] } }catch{}; try{ $j.PS.Dispose() }catch{} }
    $pool.Close(); $pool.Dispose()
  }catch{}
  $res
}
function Load-State{
  $TaskMap.Clear(); try{ Get-ScheduledTask | ForEach-Object { $TaskMap[$_.TaskPath+$_.TaskName]=[string]$_.State } }catch{}
  $list=@(); $skip=0
  Detect-Hw
  if(Test-Path "$AppDir\features.txt"){ $script:FeatSet=@(Get-Content "$AppDir\features.txt") }
  $script:PwMap=Pw-Map
  $fnRx=(@(Get-Command -CommandType Function -ErrorAction SilentlyContinue | Where-Object { -not $_.ModuleName -and $_.Name -match '^[A-Za-z][A-Za-z0-9-]{2,}$' } | ForEach-Object { [regex]::Escape($_.Name) }) -join '|')
  $seqRx='(?i)\b('+$fnRx+')\b|\$(AppDir|Snap|TaskMap|AL|Hw\w+|GpuText|CpuText|FeatSet|LogFile|Tw|Vis|PwMap|PwKey|PwSub|Cat|IdMap)\b'
  $pr=Eval-CParallel @($Tw | Where-Object { $_.Type -eq 'C' -and $_.P[2] -and ($_.P[2] -notmatch $seqRx) -and (Avail $_) })
  foreach($t in $Tw){
    if(-not (Avail $t)){ $skip++; continue }
    if($t.Type -eq 'S' -and -not (Test-Path -LiteralPath (PK $t.P[0]))){ $skip++; Wlog "Not present on this PC: $($t.Name)"; continue }
    if($t.Type -eq 'T' -and -not $TaskMap.ContainsKey($t.P[0])){ $skip++; Wlog "Not present on this PC: $($t.Name)"; continue }
    if($t.Type -ne 'A'){ if($pr.ContainsKey($t.Id)){ $t.Cur=$pr[$t.Id] }else{ $t.Cur=[bool](IsOn $t) }; $t.Want=$t.Cur }
    $list+=$t
  }
  $script:Vis=$list; $script:SkipN=$skip
}

# ---------------- small helpers used by app tweaks
function JsonSet($file,$key,$val){
  if(-not (Test-Path -LiteralPath $file)){ throw 'Settings file not found. Start the app once first.' }
  $j=Get-Content -LiteralPath $file -Raw | ConvertFrom-Json
  if($j.PSObject.Properties[$key]){ $j.$key=$val }else{ $j | Add-Member -NotePropertyName $key -NotePropertyValue $val }
  $j | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $file -Encoding UTF8
}
function JsonGet($file,$key){ try{ (Get-Content -LiteralPath $file -Raw -ErrorAction Stop | ConvertFrom-Json).$key }catch{ $null } }
function PrefSet($file,$key,$val){
  if(-not (Test-Path -LiteralPath $file)){ throw 'Preferences file not found. Start the app once first.' }
  $l=@(Get-Content -LiteralPath $file); $hit=$false
  for($i=0;$i -lt $l.Count;$i++){ if($l[$i] -like "$key=*"){ $l[$i]="$key=$val"; $hit=$true } }
  if(-not $hit){ $l+="$key=$val" }
  Set-Content -LiteralPath $file -Value $l -Encoding ASCII
}
function PrefGet($file,$key){ try{ $m=@(Get-Content -LiteralPath $file -ErrorAction Stop | Where-Object { $_ -like "$key=*" })[0]; if($m){ $m.Substring($key.Length+1) } }catch{ $null } }
function AmdSet($name,$val){
  $b='HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}'
  Get-ChildItem $b -ErrorAction SilentlyContinue | Where-Object { $_.PSChildName -match '^\d{4}$' -and ((Get-ItemProperty $_.PSPath -ErrorAction SilentlyContinue).ProviderName -match 'AMD|Advanced Micro') } | ForEach-Object { Set-ItemProperty $_.PSPath -Name $name -Value $val -Type DWord }
}
# ---------------- game booster (works on the game files, the game does not need to be open)
$BoostFile="$AppDir\boosted.json"; $BackRoot="$AppDir\GameBackups"; $Ops=@(); $BDone=@{}; $BDir=''; $BoostLog=@()
$GameList=@(@{Id='fortnite';Name='Fortnite';Store='Epic Games'},@{Id='cs2';Name='Counter-Strike 2 (CS:GO)';Store='Steam'},@{Id='minecraft';Name='Minecraft';Store='Java and Bedrock'},@{Id='valorant';Name='Valorant';Store='Riot Games'},@{Id='roblox';Name='Roblox';Store='Roblox Player or Bloxstrap'},@{Id='apex';Name='Apex Legends';Store='Steam or EA app'},@{Id='rust';Name='Rust';Store='Steam'},@{Id='gta5';Name='GTA V';Store='Steam, Rockstar or Epic'},@{Id='pubg';Name='PUBG: Battlegrounds';Store='Steam'},@{Id='overwatch';Name='Overwatch 2';Store='Battle.net'},@{Id='lol';Name='League of Legends';Store='Riot Games'},@{Id='dota2';Name='Dota 2';Store='Steam'})
function BL($m){ $script:BoostLog+=$m }
function Un-RO($f){ try{ $i=Get-Item -LiteralPath $f -Force; if($i.IsReadOnly){ $i.IsReadOnly=$false } }catch{} }
function Boost-Db{ $h=@{}; if(Test-Path -LiteralPath $BoostFile){ try{ $j=Get-Content -LiteralPath $BoostFile -Raw | ConvertFrom-Json; foreach($p in $j.PSObject.Properties){ $h[$p.Name]=$p.Value } }catch{} }; $h }
function Boost-SaveDb($h){ try{ $h | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $BoostFile -Encoding UTF8 }catch{ Wlog "Boost db: $($_.Exception.Message)" } }
function B-File($path){
  if($script:BDone.ContainsKey($path)){ return }
  $script:BDone[$path]=1
  if(Test-Path -LiteralPath $path){ $b=Join-Path $script:BDir ([IO.Path]::GetFileName($path)+'.'+$script:Ops.Count+'.bak'); Copy-Item -LiteralPath $path -Destination $b -Force; $script:Ops+=@{Kind='file';Path=$path;Backup=$b;Existed=$true} }
  else{ $script:Ops+=@{Kind='file';Path=$path;Backup='';Existed=$false} }
}
function B-Reg($k,$n,$v,$ty){
  $dup=@($script:Ops | Where-Object { $_.Kind -eq 'reg' -and $_.Key -eq $k -and $_.Name -eq $n }).Count
  if(-not $dup){ $old=RegGet $k $n; $ot='S'; if($old -is [int]){ $ot='D' }; $oldv=''; if($null -ne $old){ $oldv=[string]$old }; $script:Ops+=@{Kind='reg';Key=$k;Name=$n;Existed=($null -ne $old);Old=$oldv;OldType=$ot} }
  RegSetX $k $n $v $ty
}
function B-Exe($exe,$ifeo){
  if(-not (Test-Path -LiteralPath $exe)){ return }
  $nm=[IO.Path]::GetFileName($exe)
  $up='HKCU\Software\Microsoft\DirectX\UserGpuPreferences'; $o=[string](RegGet $up $exe)
  if($o -match 'GpuPreference=\d;'){ $nv=$o -replace 'GpuPreference=\d;','GpuPreference=2;' }else{ $nv=$o+'GpuPreference=2;' }
  B-Reg $up $exe $nv 'S'
  $lk='HKCU\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers'; $o=[string](RegGet $lk $exe); $fl=@()
  foreach($f in 'DISABLEDXMAXIMIZEDWINDOWEDMODE','HIGHDPIAWARE'){ if($o -notmatch $f){ $fl+=$f } }
  if($fl.Count){ if($o.Trim()){ $nv=$o.Trim()+' '+($fl -join ' ') }else{ $nv='~ '+($fl -join ' ') }; B-Reg $lk $exe $nv 'S' }
  if($ifeo){ $ik='HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\'+$nm+'\PerfOptions'; B-Reg $ik 'CpuPriorityClass' 3 'D'; B-Reg $ik 'IoPriority' 3 'D'; B-Reg $ik 'PagePriority' 5 'D' }
  if($ifeo){ BL "Windows: $nm uses your fastest GPU, has fullscreen optimizations off and runs at high CPU, disk and memory priority" }else{ BL "Windows: $nm uses your fastest GPU and has fullscreen optimizations off" }
}
function IniSet($file,$section,$key,$val,$only){
  $L=New-Object System.Collections.ArrayList; foreach($x in [IO.File]::ReadAllLines($file)){ [void]$L.Add($x) }
  $in=$false; $found=$false; $set=$false; $last=-1
  for($i=0;$i -lt $L.Count;$i++){
    $t=$L[$i].Trim()
    if($t -match '^\[(.+)\]$'){ $in=($Matches[1] -ieq $section); if($in){ $found=$true; $last=$i }; continue }
    if($in){ if($t -ne ''){ $last=$i }; if($t -match ('^'+[regex]::Escape($key)+'\s*=')){ $L[$i]="$key=$val"; $set=$true } }
  }
  if(-not $set -and -not $only){ if($found){ $L.Insert($last+1,"$key=$val") }else{ [void]$L.Add(''); [void]$L.Add("[$section]"); [void]$L.Add("$key=$val") }; $set=$true }
  if($set){ [IO.File]::WriteAllLines($file,[string[]]$L.ToArray()) }
  $set
}
function IniPat($f,$pat,$val){
  $L=@([IO.File]::ReadAllLines($f)); $n=0
  for($i=0;$i -lt $L.Count;$i++){ if($L[$i] -match '^\s*([^=;#\[\s][^=]*?)\s*=\s*(.*)$'){ $k=$Matches[1]; $old=$Matches[2]; if($k -match $pat -and $old -ne $val){ $L[$i]="$k=$val"; $n++ } } }
  if($n){ [IO.File]::WriteAllLines($f,[string[]]$L) }; $n
}
function OptSet($f,$k,$v){
  $L=@([IO.File]::ReadAllLines($f)); $hit=$false
  for($i=0;$i -lt $L.Count;$i++){ if($L[$i] -match ('^'+[regex]::Escape($k)+':(.*)$')){ $old=$Matches[1]; if($old.StartsWith('"')){ $nv='"'+$v+'"' }else{ $nv=$v }; $L[$i]="${k}:$nv"; $hit=$true } }
  if($hit){ [IO.File]::WriteAllLines($f,[string[]]$L) }; $hit
}
function KvSet($f,$k,$v){
  $t=[IO.File]::ReadAllText($f); $re='(?m)^(\s*"'+[regex]::Escape($k)+'"\s+)"[^"]*"'
  if([regex]::IsMatch($t,$re)){ [IO.File]::WriteAllText($f,[regex]::Replace($t,$re,('${1}"'+$v+'"'))); $true }else{ $false }
}
function Vdf-Span($txt,$path){
  $tok=[regex]::Matches($txt,'"((?:[^"\\]|\\.)*)"|([{}])'); $st=New-Object System.Collections.ArrayList; $key=$null; $expect=$true; $open=-1; $depth=0
  foreach($m in $tok){
    if($m.Groups[2].Success){
      if($m.Value -eq '{'){
        [void]$st.Add(@{Key=$key;Open=$m.Index}); $expect=$true
        if($open -lt 0 -and $st.Count -eq $path.Count){ $ok=$true; for($i=0;$i -lt $path.Count;$i++){ if($st[$i].Key -ine $path[$i]){ $ok=$false } }; if($ok){ $open=$m.Index; $depth=$st.Count } }
      }else{
        if($st.Count -gt 0){ $st.RemoveAt($st.Count-1) }; $expect=$true
        if($open -ge 0 -and $st.Count -lt $depth){ return @{Open=$open;Close=$m.Index} }
      }
    }else{ if($expect){ $key=$m.Groups[1].Value; $expect=$false }else{ $expect=$true } }
  }
  $null
}
function Steam-LaunchOpts($f,$appid,$want){
  $t=[IO.File]::ReadAllText($f)
  $sp=Vdf-Span $t @('UserLocalConfigStore','Software','Valve','Steam','apps',$appid)
  if($sp){
    $inner=$t.Substring($sp.Open+1,$sp.Close-$sp.Open-1); $m=[regex]::Match($inner,'"LaunchOptions"\s+"((?:[^"\\]|\\.)*)"')
    if($m.Success){
      $cur=$m.Groups[1].Value; $add=@($want | Where-Object { $cur -notmatch [regex]::Escape($_) }); if($add.Count -eq 0){ return 'already set' }
      $new=($cur+' '+($add -join ' ')).Trim(); $abs=$sp.Open+1+$m.Groups[1].Index; $t=$t.Substring(0,$abs)+$new+$t.Substring($abs+$m.Groups[1].Length)
    }else{ $t=$t.Insert($sp.Open+1,"`n`t`t`t`t`t`"LaunchOptions`"`t`t`"$($want -join ' ')`"") }
  }else{
    $ap=Vdf-Span $t @('UserLocalConfigStore','Software','Valve','Steam','apps'); if(-not $ap){ return 'apps section not found' }
    $t=$t.Insert($ap.Close,"`t`t`t`"$appid`"`n`t`t`t{`n`t`t`t`t`"LaunchOptions`"`t`t`"$($want -join ' ')`"`n`t`t`t}`n")
  }
  [IO.File]::WriteAllText($f,$t,(New-Object Text.UTF8Encoding($false))); 'ok'
}
function Get-SteamInfo{
  $sp=[string](RegGet 'HKCU\Software\Valve\Steam' 'SteamPath'); if(-not $sp){ return $null }
  $sp=$sp -replace '/','\'; $libs=@($sp); $vf="$sp\steamapps\libraryfolders.vdf"
  if(Test-Path -LiteralPath $vf){ foreach($m in [regex]::Matches((Get-Content -LiteralPath $vf -Raw),'"path"\s+"([^"]+)"')){ $libs+=($m.Groups[1].Value -replace '\\\\','\') } }
  @{Path=$sp;Libs=@($libs | Select-Object -Unique)}
}
function Find-Game($id){
  $r=@{Found=$false;Info='Not installed';Exes=@();Dir=''}
  try{
    if($id -eq 'fortnite'){
      foreach($f in @(Get-ChildItem "$env:ProgramData\Epic\EpicGamesLauncher\Data\Manifests\*.item" -ErrorAction SilentlyContinue)){
        try{ $j=Get-Content -LiteralPath $f.FullName -Raw | ConvertFrom-Json; if($j.DisplayName -eq 'Fortnite'){ $e=Join-Path $j.InstallLocation 'FortniteGame\Binaries\Win64\FortniteClient-Win64-Shipping.exe'; if(Test-Path -LiteralPath $e){ $r.Found=$true; $r.Exes=@($e); $r.Dir=$j.InstallLocation; $r.Info=$j.InstallLocation } } }catch{}
      }
    }elseif($id -eq 'cs2'){
      $st=Get-SteamInfo
      if($st){ foreach($l in $st.Libs){ $d="$l\steamapps\common\Counter-Strike Global Offensive"; $e="$d\game\bin\win64\cs2.exe"; if(Test-Path -LiteralPath $e){ $r.Found=$true; $r.Exes=@($e); $r.Dir=$d; $r.Info=$d; break } } }
    }elseif($id -eq 'minecraft'){
      $jo="$env:APPDATA\.minecraft\options.txt"; $bo="$env:LOCALAPPDATA\Packages\Microsoft.MinecraftUWP_8wekyb3d8bbwe\LocalState\games\com.mojang\minecraftpe\options.txt"
      $kinds=@(); if(Test-Path -LiteralPath $jo){ $kinds+='Java' }; if(Test-Path -LiteralPath $bo){ $kinds+='Bedrock' }
      if($kinds.Count){ $r.Found=$true; $r.Info=($kinds -join ' and ')+' edition found'; $r.Exes=@(Get-ChildItem "$env:APPDATA\.minecraft\runtime","${env:ProgramFiles(x86)}\Minecraft Launcher\runtime" -Recurse -Filter javaw.exe -ErrorAction SilentlyContinue | ForEach-Object { $_.FullName }) }
    }elseif($id -eq 'valorant'){
      $root=$null; $y="$env:ProgramData\Riot Games\Metadata\valorant.live\valorant.live.product_settings.yaml"
      if(Test-Path -LiteralPath $y){ $m=[regex]::Match((Get-Content -LiteralPath $y -Raw),'product_install_full_path:\s*"?([^"\r\n]+)"?'); if($m.Success){ $root=($m.Groups[1].Value.Trim() -replace '\\\\','\') } }
      if(-not $root){ foreach($d in (Get-PSDrive -PSProvider FileSystem)){ if(Test-Path -LiteralPath "$($d.Root)Riot Games\VALORANT"){ $root="$($d.Root)Riot Games\VALORANT"; break } } }
      if($root){ $e=Join-Path $root 'live\ShooterGame\Binaries\Win64\VALORANT-Win64-Shipping.exe'; if((Test-Path -LiteralPath $e) -or (Test-Path "$env:LOCALAPPDATA\VALORANT\Saved\Config")){ $r.Found=$true; $r.Dir=$root; $r.Info=$root; if(Test-Path -LiteralPath $e){ $r.Exes=@($e) } } }
    }elseif($id -eq 'roblox'){
      $rb=@("$env:LOCALAPPDATA\Roblox","${env:ProgramFiles(x86)}\Roblox"); $st=@()
      foreach($sn in 'Bloxstrap','Fishstrap','Voidstrap','Lunastrap'){ $sp="$env:LOCALAPPDATA\$sn"; if(Test-Path -LiteralPath $sp){ $st+=$sp } }
      try{ $il=([string](Get-ItemProperty 'HKCU:\Software\Bloxstrap' -ErrorAction Stop).InstallLocation).TrimEnd('\'); if($il -and (Test-Path -LiteralPath $il) -and ($st -notcontains $il)){ $st+=$il } }catch{}
      $v=@(); foreach($b in ($rb+$st)){ $v+=@(Get-ChildItem "$b\Versions\*\RobloxPlayerBeta.exe" -ErrorAction SilentlyContinue) }
      if($v.Count){ $r.Found=$true; $r.Strap=$st; $r.Exes=@($v | ForEach-Object { $_.FullName } | Select-Object -Unique); $r.Dir=$v[0].DirectoryName; $r.Info=$v[0].DirectoryName }
    }elseif($id -eq 'apex'){
      $cf="$env:USERPROFILE\Saved Games\Respawn\Apex\local\videoconfig.txt"; $d=Find-SteamApp 'Apex Legends'; $ex=@()
      if($d){ foreach($n in 'r5apex.exe','r5apex_dx12.exe'){ if(Test-Path -LiteralPath "$d\$n"){ $ex+="$d\$n" } } }
      if((Test-Path -LiteralPath $cf) -or $ex.Count){ $r.Found=$true; $r.Exes=$ex; $r.Dir=$d; if($d){ $r.Info=$d }else{ $r.Info='Settings found' } }
    }elseif($id -eq 'rust'){
      $d=Find-SteamApp 'Rust'; if($d){ $r.Found=$true; $r.Dir=$d; $r.Info=$d; $r.Exes=@(@("$d\RustClient.exe") | Where-Object { Test-Path -LiteralPath $_ }) }
    }elseif($id -eq 'gta5'){
      $d=Find-SteamApp 'Grand Theft Auto V'; if(-not $d){ foreach($c in "$env:ProgramFiles\Rockstar Games\Grand Theft Auto V","${env:ProgramFiles(x86)}\Rockstar Games\Grand Theft Auto V","$env:ProgramFiles\Epic Games\GTAV"){ if(Test-Path -LiteralPath $c){ $d=$c; break } } }
      $cf="$env:USERPROFILE\Documents\Rockstar Games\GTA V\settings.xml"
      if($d -or (Test-Path -LiteralPath $cf)){ $r.Found=$true; $r.Dir=$d; if($d){ $r.Info=$d }else{ $r.Info='Settings found' }; if($d){ $r.Exes=@(@("$d\GTA5.exe") | Where-Object { Test-Path -LiteralPath $_ }) } }
    }elseif($id -eq 'pubg'){
      $d=Find-SteamApp 'PUBG'; $cf="$env:LOCALAPPDATA\TslGame\Saved\Config\WindowsNoEditor\GameUserSettings.ini"
      if($d -or (Test-Path -LiteralPath $cf)){ $r.Found=$true; $r.Dir=$d; if($d){ $r.Info=$d }else{ $r.Info='Settings found' }; if($d){ $r.Exes=@(@("$d\TslGame\Binaries\Win64\TslGame.exe") | Where-Object { Test-Path -LiteralPath $_ }) } }
    }elseif($id -eq 'overwatch'){
      if(Test-Path -LiteralPath "$env:USERPROFILE\Documents\Overwatch\Settings\Settings_v0.ini"){ $r.Found=$true; $r.Info='Settings found' }
    }elseif($id -eq 'lol'){
      $root=$null; foreach($dv in (Get-PSDrive -PSProvider FileSystem)){ if(Test-Path -LiteralPath "$($dv.Root)Riot Games\League of Legends"){ $root="$($dv.Root)Riot Games\League of Legends"; break } }
      if($root){ $r.Found=$true; $r.Dir=$root; $r.Info=$root; $r.Exes=@(@("$root\Game\League of Legends.exe") | Where-Object { Test-Path -LiteralPath $_ }) }
    }elseif($id -eq 'dota2'){
      $d=Find-SteamApp 'dota 2 beta'; if($d){ $r.Found=$true; $r.Dir=$d; $r.Info=$d; $r.Exes=@(@("$d\game\bin\win64\dota2.exe") | Where-Object { Test-Path -LiteralPath $_ }) }
    }
  }catch{ Wlog "Find-Game $id : $($_.Exception.Message)" }
  $r
}
function Boost-Running($id){
  if($id -like 'custom:*'){ $rr=(Boost-Db)[$id]; if($rr -and (Get-Process -Name ([IO.Path]::GetFileNameWithoutExtension([string]$rr.Exe)) -ErrorAction SilentlyContinue)){ return [string]$rr.Name }; return '' }
  if($id -eq 'minecraft'){ $p=@(Get-CimInstance Win32_Process -Filter "Name='javaw.exe' OR Name='Minecraft.Windows.exe'" -ErrorAction SilentlyContinue | Where-Object { $_.Name -like 'Minecraft*' -or $_.CommandLine -match 'minecraft' }); if($p.Count){ return 'Minecraft' }; return '' }
  $map=@{fortnite=@('FortniteClient-Win64-Shipping','EpicGamesLauncher');cs2=@('cs2');valorant=@('VALORANT-Win64-Shipping','VALORANT','RiotClientServices');roblox=@('RobloxPlayerBeta');apex=@('r5apex','r5apex_dx12');rust=@('RustClient');gta5=@('GTA5','PlayGTAV');pubg=@('TslGame');overwatch=@('Overwatch');lol=@('League of Legends','LeagueClient');dota2=@('dota2')}
  foreach($n in $map[$id]){ if(Get-Process -Name $n -ErrorAction SilentlyContinue){ return $n } }
  ''
}
function Boost-Fortnite($i){
  $cfg="$env:LOCALAPPDATA\FortniteGame\Saved\Config\WindowsClient\GameUserSettings.ini"
  if(Test-Path -LiteralPath $cfg){
    B-File $cfg; Un-RO $cfg; $n=0; $sec='/Script/FortniteGame.FortGameUserSettings'
    foreach($kv in @(@($sec,'bUseVSync','False',0),@($sec,'FrameRateLimit','0.000000',0),@($sec,'bMotionBlur','False',1),@($sec,'bShowGrass','False',1),@($sec,'bUseDynamicResolution','False',1),@($sec,'bUseHDRDisplayOutput','False',1),
      @('ScalabilityGroups','sg.ViewDistanceQuality','0',0),@('ScalabilityGroups','sg.AntiAliasingQuality','0',0),@('ScalabilityGroups','sg.ShadowQuality','0',0),@('ScalabilityGroups','sg.PostProcessQuality','0',0),@('ScalabilityGroups','sg.TextureQuality','0',0),@('ScalabilityGroups','sg.EffectsQuality','0',0),@('ScalabilityGroups','sg.FoliageQuality','0',0),@('ScalabilityGroups','sg.ShadingQuality','0',0),@('ScalabilityGroups','sg.GlobalIlluminationQuality','0',1),@('ScalabilityGroups','sg.ReflectionQuality','0',1),
      @('D3DRHIPreference','PreferredRHI','dx11',0),@('D3DRHIPreference','PreferredFeatureLevel','es31',0))){
      if(IniSet $cfg $kv[0] $kv[1] $kv[2] ([bool]$kv[3])){ $n++ }
    }
    $rs=Potato-Res; $fs='/Script/FortniteGame.FortGameUserSettings'
    foreach($kv in @(@($fs,'bShowGrass','False'),@($fs,'bAllowMultithreadedRendering','True'),@($fs,'bMotionBlur','False'),@($fs,'bUseDynamicResolution','False'),@($fs,'bDisplayPerfGraph','False'))){ if(IniSet $cfg $kv[0] $kv[1] $kv[2] $true){ $n++ } }
    foreach($kv in @(@($fs,'ResolutionSizeX',$rs[0]),@($fs,'ResolutionSizeY',$rs[1]),@($fs,'LastUserConfirmedResolutionSizeX',$rs[0]),@($fs,'LastUserConfirmedResolutionSizeY',$rs[1]),@('ScalabilityGroups','sg.ResolutionQuality',60))){ if(IniSet $cfg $kv[0] $kv[1] ([string]$kv[2]) $true){ $n++ } }
    BL "Fortnite: $n settings written (lowest quality, no VSync, unlimited FPS, performance mode with DirectX 11, resolution $($rs[0])x$($rs[1]) at 60 percent 3D resolution)"
  }else{ BL 'Fortnite: settings file not found. Start Fortnite once so it creates it, then press Boost again.' }
  Boost-UeEngine "$env:LOCALAPPDATA\FortniteGame\Saved\Config\WindowsClient\Engine.ini" $true
  foreach($e in $i.Exes){ B-Exe $e $true }
}
function Boost-Cs2($i){
  $st=Get-SteamInfo; $n=0; $users=@(); $rs=Potato-Res
  if($st){ $users=@(Get-ChildItem "$($st.Path)\userdata" -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^\d+$' }) }
  foreach($u in $users){
    $vf="$($u.FullName)\730\local\cfg\cs2_video.txt"
    if(Test-Path -LiteralPath $vf){
      B-File $vf; Un-RO $vf
      foreach($kv in @(@('setting.msaa_samples','0'),@('setting.mat_vsync','0'),@('setting.r_low_latency','1'),@('setting.videocfg_shadow_quality','0'),@('setting.videocfg_dynamic_shadows','0'),@('setting.videocfg_texture_detail','0'),@('setting.videocfg_particle_detail','0'),@('setting.videocfg_ao_detail','0'),@('setting.videocfg_fsr_detail','0'),@('setting.r_csgo_cmaa_enable','0'),@('setting.defaultres',[string]$rs[0]),@('setting.defaultresheight',[string]$rs[1]))){ if(KvSet $vf $kv[0] $kv[1]){ $n++ } }
    }
  }
  if($n){ BL "CS2: $n video settings lowered (no anti-aliasing, no VSync, low shadows, textures, particles and ambient occlusion, low latency on, resolution $($rs[0])x$($rs[1]))" }else{ BL 'CS2: no video settings file found. Start CS2 once, then press Boost again.' }
  $ac="$($i.Dir)\game\csgo\cfg\autoexec.cfg"; B-File $ac; if(-not (Test-Path -LiteralPath (Split-Path $ac -Parent))){ [void](New-Item (Split-Path $ac -Parent) -ItemType Directory -Force) }
  $old=''; if(Test-Path -LiteralPath $ac){ Un-RO $ac; $old=[IO.File]::ReadAllText($ac) }
  $old=[regex]::Replace($old,'(?s)\r?\n?// obsidian-begin.*?// obsidian-end\r?\n?','')
  [IO.File]::WriteAllText($ac,$old.TrimEnd()+"`r`n// obsidian-begin`r`nfps_max 0`r`nfps_max_ui 120`r`n// obsidian-end`r`n"); BL 'CS2: autoexec.cfg now removes the FPS limit'
  if(Get-Process -Name steam -ErrorAction SilentlyContinue){ BL 'CS2: launch options skipped because Steam is open. Close Steam and press Boost again to add -novid -high.' }
  else{
    $m=0; foreach($u in $users){ $lc="$($u.FullName)\config\localconfig.vdf"; if(Test-Path -LiteralPath $lc){ B-File $lc; $res=Steam-LaunchOpts $lc '730' @('-novid','-high','-nojoy'); if($res -eq 'ok'){ $m++ } } }
    if($m){ BL "CS2: launch options -novid -high -nojoy added for $m Steam account(s)" }else{ BL 'CS2: launch options were already set or no Steam account was found' }
  }
  foreach($e in $i.Exes){ B-Exe $e $true }
}
function Boost-Minecraft($i){
  $o="$env:APPDATA\.minecraft\options.txt"
  if(Test-Path -LiteralPath $o){
    B-File $o; Un-RO $o; $n=0
    foreach($kv in @(@('graphicsMode','0'),@('fancyGraphics','false'),@('renderDistance','2'),@('simulationDistance','5'),@('maxFps','260'),@('enableVsync','false'),@('particles','2'),@('ao','false'),@('biomeBlendRadius','0'),@('mipmapLevels','0'),@('entityShadows','false'),@('renderClouds','false'),@('entityDistanceScaling','0.5'),@('bobView','false'))){ if(OptSet $o $kv[0] $kv[1]){ $n++ } }
    BL "Minecraft Java: $n options lowered (fast graphics, 2 chunk render distance, minimal particles, no shadows or clouds, unlimited FPS, no VSync)"
  }
  $bo="$env:LOCALAPPDATA\Packages\Microsoft.MinecraftUWP_8wekyb3d8bbwe\LocalState\games\com.mojang\minecraftpe\options.txt"
  if(Test-Path -LiteralPath $bo){
    B-File $bo; Un-RO $bo; $n=0
    foreach($kv in @(@('gfx_viewdistance','48'),@('gfx_particleviewdistance','24'),@('gfx_fancygraphics','0'),@('gfx_vsync','0'),@('gfx_fancyskies','0'),@('gfx_transparentleaves','0'),@('gfx_smoothlighting','0'),@('gfx_msaa','1'),@('gfx_bobbing','0'))){ if(OptSet $bo $kv[0] $kv[1]){ $n++ } }
    BL "Minecraft Bedrock: $n options lowered"
  }
  $lp="$env:APPDATA\.minecraft\launcher_profiles.json"
  if(Test-Path -LiteralPath $lp){
    try{
      $j=Get-Content -LiteralPath $lp -Raw | ConvertFrom-Json; $ram=[Math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB); $x=[Math]::Max(2,[Math]::Min(6,[Math]::Floor($ram/2)))
      $ja="-Xmx${x}G -Xms2G -XX:+UseG1GC -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -XX:MaxGCPauseMillis=50 -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M -XX:G1ReservePercent=20 -XX:InitiatingHeapOccupancyPercent=15"
      $c=0; foreach($p in $j.profiles.PSObject.Properties){ if(-not $p.Value.PSObject.Properties['javaArgs']){ $p.Value | Add-Member -NotePropertyName javaArgs -NotePropertyValue $ja; $c++ } }
      if($c){ B-File $lp; Un-RO $lp; $j | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath $lp -Encoding UTF8; BL "Minecraft Java: faster Java memory flags (${x} GB, G1 garbage collector) added to $c launcher profile(s)" }
    }catch{ BL "Minecraft Java: launcher profiles were left alone ($($_.Exception.Message))" }
  }
  foreach($e in $i.Exes){ B-Exe $e $false }
}
function Boost-Valorant($i){
  $root="$env:LOCALAPPDATA\VALORANT\Saved\Config"; $n=0
  foreach($f in @(Get-ChildItem $root -Recurse -Include GameUserSettings.ini,RiotUserSettings.ini -ErrorAction SilentlyContinue)){
    B-File $f.FullName; Un-RO $f.FullName
    $n+=IniPat $f.FullName '(MaterialQuality|TextureQuality|DetailQuality|UIQuality|AntiAliasing|Anisotropic|^sg\.(ViewDistance|AntiAliasing|Shadow|PostProcess|Texture|Effects|Foliage|Shading)Quality)' '0'
    $n+=IniPat $f.FullName '(Vsync|VSync|Bloom|Distortion|Vignette|CastShadows|FirstPersonShadows|ImproveClarity)' 'False'
  }
  $rs=Potato-Res; foreach($f in @(Get-ChildItem $root -Recurse -Include GameUserSettings.ini -ErrorAction SilentlyContinue)){ $n+=IniPat $f.FullName '^(ResolutionSizeX|LastUserConfirmedResolutionSizeX|DesiredScreenWidth|LastUserConfirmedDesiredScreenWidth)$' ([string]$rs[0]); $n+=IniPat $f.FullName '^(ResolutionSizeY|LastUserConfirmedResolutionSizeY|DesiredScreenHeight|LastUserConfirmedDesiredScreenHeight)$' ([string]$rs[1]) }
  if($n){ BL "Valorant: $n graphics values lowered (low quality, resolution $($rs[0])x$($rs[1]), no VSync, bloom, distortion or vignette). Riot can sync some settings from its cloud, Obsidian re-applies them when it opens." }else{ BL 'Valorant: no settings file found. Start Valorant once, then press Boost again.' }
  foreach($e in $i.Exes){ B-Exe $e $false }
}
function Roblox-Flags($cs){
  $cf="$cs\ClientAppSettings.json"
  try{
    if(-not (Test-Path -LiteralPath $cs)){ [void](New-Item $cs -ItemType Directory -Force) }
    B-File $cf; $j=$null; if(Test-Path -LiteralPath $cf){ try{ $j=Get-Content -LiteralPath $cf -Raw | ConvertFrom-Json }catch{} }; if(-not $j){ $j=New-Object PSObject }
    foreach($kv in @(@('DFIntTaskSchedulerTargetFps',9999),@('FFlagDebugGraphicsPreferD3D11',$true),@('FIntDebugForceMSAASamples',1),@('DFIntDebugFRMQualityLevelOverride',1),@('FIntRenderShadowIntensity',0),@('FFlagDisablePostFx',$true),@('DFIntRenderGrassDetailStrands',0),@('FIntRobloxGuiBlurIntensity',0),@('FFlagHandleAltEnterFullscreenManually',$false),@('DFFlagDisableDPIScale',$true),@('FIntFRMMinGrassDistance',0),@('FIntFRMMaxGrassDistance',0),@('FFlagGlobalWindActivated',$false),@('FFlagGlobalWindRendering',$false),@('DFFlagTextureQualityOverrideEnabled',$true),@('DFIntTextureQualityOverride',0))){ if($j.PSObject.Properties[$kv[0]]){ $j.($kv[0])=$kv[1] }else{ $j | Add-Member -NotePropertyName $kv[0] -NotePropertyValue $kv[1] } }
    $j | ConvertTo-Json | Set-Content -LiteralPath $cf -Encoding ASCII; return $true
  }catch{ Wlog "Roblox flags: $($_.Exception.Message)"; return $false }
}
function Boost-Roblox($i){
  $gb="$env:LOCALAPPDATA\Roblox\GlobalBasicSettings_13.xml"
  if(Test-Path -LiteralPath $gb){
    B-File $gb; Un-RO $gb; $t=[IO.File]::ReadAllText($gb)
    $t2=[regex]::Replace($t,'(<int name="GraphicsQualityLevel">)\d+(</int>)','${1}1${2}'); $t2=[regex]::Replace($t2,'(<token name="SavedQualityLevel">)\d+(</token>)','${1}1${2}')
    if($t2 -ne $t){ [IO.File]::WriteAllText($gb,$t2); BL 'Roblox: graphics quality set to the lowest level' }else{ BL 'Roblox: graphics quality was already the lowest level' }
  }
  $c=0; $sd=@($i.Strap | Where-Object { $_ })
  foreach($e in $i.Exes){
    $isS=$false; foreach($s in $sd){ if($s -and $e -like "$s\*"){ $isS=$true } }
    if(-not $isS){ if(Roblox-Flags (Join-Path (Split-Path $e -Parent) 'ClientSettings')){ $c++ } }
    B-Exe $e $true
  }
  foreach($s in $sd){ if($s -and (Roblox-Flags "$s\Modifications\ClientSettings")){ $c++ } }
  if($sd.Count){ BL 'Roblox: a Bloxstrap-style launcher was found. Its own FastFlag folder is used so the launcher keeps your flags on updates.' }
  if($c){ BL "Roblox: hidden FPS flags written (FPS cap removed, DirectX 11, MSAA off) for $c location(s). Roblox resets them on updates, Obsidian re-applies them when it opens." }
}
function Potato-Res{
  try{ Add-Type -AssemblyName System.Windows.Forms; $b=[Windows.Forms.Screen]::PrimaryScreen.Bounds; $a=$b.Width/$b.Height; $h=720; if($b.Height -le 800){ $h=[Math]::Max(480,[int]($b.Height*0.75)) }; $w=[int]([Math]::Round($h*$a/2)*2); return @($w,$h) }catch{ return @(1280,720) }
}
function Find-SteamApp($folder){ $st=Get-SteamInfo; if($st){ foreach($l in $st.Libs){ $d="$l\steamapps\common\$folder"; if(Test-Path -LiteralPath $d){ return $d } } }; $null }
function IniQ($f,$pat,$val){
  $L=@([IO.File]::ReadAllLines($f)); $n=0
  for($i=0;$i -lt $L.Count;$i++){
    if($L[$i] -match '^(\s*([^=;#\[\s][^=]*?)\s*=\s*)"?([^"\r\n]*)"?\s*$'){
      $pre=$Matches[1]; $k=$Matches[2]; $cur=$Matches[3]
      if($k -match $pat -and $cur -ne $val){ $L[$i]=$pre+'"'+$val+'"'; $n++ }
    }
  }
  if($n){ [IO.File]::WriteAllLines($f,[string[]]$L) }; $n
}
function CfgSet($f,$k,$v){ $t=[IO.File]::ReadAllText($f); $re='(?m)^(\s*'+[regex]::Escape($k)+'\s+)"[^"]*"'; if([regex]::IsMatch($t,$re)){ [IO.File]::WriteAllText($f,[regex]::Replace($t,$re,('${1}"'+$v+'"'))); $true }else{ $false } }
function XmlSet($f,$map){
  $x=New-Object System.Xml.XmlDocument; $x.PreserveWhitespace=$true; $x.Load($f); $n=0
  foreach($k in $map.Keys){ foreach($nd in @($x.SelectNodes("//$k"))){ if($nd.HasAttribute('value') -and $nd.GetAttribute('value') -ne [string]$map[$k]){ $nd.SetAttribute('value',[string]$map[$k]); $n++ } } }
  if($n){ $x.Save($f) }; $n
}
function Boost-SteamOpts($label,$appid,$opts){
  $st=Get-SteamInfo; if(-not $st){ return }
  if(Get-Process -Name steam -ErrorAction SilentlyContinue){ BL "${label}: launch options skipped because Steam is open. Close Steam and press Boost again to add $($opts -join ' ')."; return }
  $m=0
  foreach($u in @(Get-ChildItem "$($st.Path)\userdata" -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^\d+$' })){ $lc="$($u.FullName)\config\localconfig.vdf"; if(Test-Path -LiteralPath $lc){ B-File $lc; if((Steam-LaunchOpts $lc $appid $opts) -eq 'ok'){ $m++ } } }
  if($m){ BL "${label}: launch options $($opts -join ' ') added for $m Steam account(s)" }else{ BL "${label}: launch options were already set or no Steam account was found" }
}
function Boost-TurboAdd($exes){
  try{ $f="$AppDir\turbo-games.txt"; $have=@(); if(Test-Path -LiteralPath $f){ $have=@(Get-Content -LiteralPath $f) }
    foreach($e in @($exes)){ $n=[IO.Path]::GetFileNameWithoutExtension([string]$e); if($n -and ($have -notcontains $n)){ Add-Content -LiteralPath $f -Value $n; $have+=$n } } }catch{}
}
function Boost-UeEngine($eng,$ue5=$false){
  try{
    if(-not (Test-Path -LiteralPath (Split-Path $eng -Parent))){ return }
    B-File $eng; $old=''; if(Test-Path -LiteralPath $eng){ Un-RO $eng; $old=[IO.File]::ReadAllText($eng) }
    $old=[regex]::Replace($old,'(?s)\r?\n?; obsidian-begin.*?; obsidian-end\r?\n?','')
    $cv='r.ShadowQuality=0','r.MotionBlurQuality=0','r.DepthOfFieldQuality=0','r.BloomQuality=0','r.LensFlareQuality=0','r.SSR.Quality=0','r.AmbientOcclusionLevels=0','r.AmbientOcclusionMaxQuality=0','r.RefractionQuality=0','r.MaxAnisotropy=0','r.DetailMode=0','r.TranslucencyLightingVolumeDim=4','r.SceneColorFormat=3','r.FastBlurThreshold=0','r.ScreenPercentage=60','r.ViewDistanceScale=0.4','foliage.DensityScale=0','grass.DensityScale=0','r.Tonemapper.Quality=0','r.LightShaftQuality=0','r.PostProcessAAQuality=0','r.DefaultFeature.AntiAliasing=0','r.DefaultFeature.MotionBlur=0','r.DefaultFeature.AmbientOcclusion=0','r.DefaultFeature.Bloom=0','r.DefaultFeature.LensFlare=0','r.DefaultFeature.AutoExposure=0','r.SSS.Quality=0','r.SeparateTranslucency=0','r.Shadow.CSM.MaxCascades=1','r.EyeAdaptationQuality=0'
    if($ue5){ $cv+='r.Shadow.Virtual.Enable=0','r.DynamicGlobalIlluminationMethod=0','r.ReflectionMethod=0','r.Lumen.DiffuseIndirect.Allow=0','r.Lumen.Reflections.Allow=0','r.VolumetricFog=0','r.VolumetricCloud=0' }
    [IO.File]::WriteAllText($eng,$old.TrimEnd()+"`r`n; obsidian-begin`r`n[SystemSettings]`r`n"+($cv -join "`r`n")+"`r`n; obsidian-end`r`n")
    BL "Engine.ini: $($cv.Count) extra rendering switches added (60 percent render resolution, short view distance, no grass, shadows, blur, bloom, reflections, ambient occlusion or anti-aliasing)"
  }catch{ Wlog "Engine.ini: $($_.Exception.Message)" }
}
function Boost-Apex($i){
  $rs=Potato-Res
  $cf="$env:USERPROFILE\Saved Games\Respawn\Apex\local\videoconfig.txt"
  if(Test-Path -LiteralPath $cf){
    B-File $cf; Un-RO $cf; $n=0
    foreach($kv in @(@('setting.mat_vsync_mode','0'),@('setting.cl_gib_allow','0'),@('setting.cl_ragdoll_maxcount','0'),@('setting.csm_enabled','0'),@('setting.csm_coverage','0'),@('setting.csm_cascade_res','0'),@('setting.volumetric_lighting','0'),@('setting.mat_depthfeather_enable','0'),@('setting.mat_forceaniso','0'),@('setting.mat_antialias_mode','0'),@('setting.r_lod_switch_scale','0.35'),@('setting.shadow_enable','0'),@('setting.particle_cpu_level','0'),@('setting.ssao_enabled','0'),@('setting.stream_memory','0'),@('setting.fadeDistScale','0.5'),@('setting.defaultres',[string]$rs[0]),@('setting.defaultresheight',[string]$rs[1]))){ if(KvSet $cf $kv[0] $kv[1]){ $n++ } }
    BL "Apex Legends: $n video settings lowered (resolution $($rs[0])x$($rs[1]), no VSync, no shadows, no volumetric lighting, no ambient occlusion, minimum particles, no gibs or ragdolls)"
  }else{ BL 'Apex Legends: videoconfig.txt not found. Start Apex once, then press Boost again.' }
  Boost-SteamOpts 'Apex Legends' '1172470' @('-novid','-high','-forcenovsync')
  foreach($e in $i.Exes){ B-Exe $e $true }
}
function Boost-Rust($i){
  $cf="$($i.Dir)\cfg\client.cfg"
  if(Test-Path -LiteralPath $cf){
    B-File $cf; Un-RO $cf; $n=0
    foreach($kv in @(@('graphics.quality','0'),@('graphics.shadowquality','0'),@('graphics.shadowlights','0'),@('graphics.shaderlod','0'),@('graphics.lodbias','0.25'),@('grass.displacement','False'),@('decor.quality','0'),@('graphics.parallax','0'),@('effects.ao','False'),@('effects.motionblur','False'),@('effects.bloom','False'),@('effects.shafts','False'),@('effects.lensdirt','False'),@('effects.vignet','False'),@('effects.antialiasing','0'),@('effects.maxgibs','0'),@('grass.quality','0'),@('terrain.quality','0'),@('tree.quality','0'),@('water.quality','0'),@('particle.quality','0'),@('mesh.quality','0'),@('fps.limit','0'))){ if(CfgSet $cf $kv[0] $kv[1]){ $n++ } }
    BL "Rust: $n settings lowered (lowest quality, no shadows, no ambient occlusion, no bloom, no gibs, minimal grass, trees, terrain and water)"
  }else{ BL 'Rust: client.cfg not found. Start Rust once, then press Boost again.' }
  Boost-SteamOpts 'Rust' '252490' @('-high','-nolog',('-cpuCount '+[Environment]::ProcessorCount),('-exThreads '+[Environment]::ProcessorCount))
  foreach($e in $i.Exes){ B-Exe $e $true }
}
function Boost-Gta5($i){
  $rs=Potato-Res
  $cf="$env:USERPROFILE\Documents\Rockstar Games\GTA V\settings.xml"
  if(Test-Path -LiteralPath $cf){
    B-File $cf; Un-RO $cf
    $n=XmlSet $cf @{Tessellation=0;ShadowQuality=0;ReflectionQuality=0;ReflectionMSAA=0;SSAO=0;AnisotropicFiltering=0;MSAA=0;MSAAFragments=0;MSAAQuality=0;TextureQuality=0;ParticleQuality=0;WaterQuality=0;GrassQuality=0;ShaderQuality=0;Shadow_SoftShadows=0;UltraShadows_Enabled='false';Shadow_ParticleShadows='false';Shadow_LongShadows='false';Shadow_Distance='0.500000';DoF='false';FXAA_Enabled='false';TXAA_Enabled='false';Lighting_FogVolumes='false';Shader_SSA='false';PostFX=0;MotionBlurStrength='0.000000';VSync=0;ScreenWidth=$rs[0];ScreenHeight=$rs[1]}
    BL "GTA V: $n settings lowered (resolution $($rs[0])x$($rs[1]), no MSAA, no tessellation, minimal shadows, reflections, grass, water and particles, no VSync, no depth of field or motion blur)"
  }else{ BL 'GTA V: settings.xml not found. Start GTA V once, then press Boost again.' }
  Boost-SteamOpts 'GTA V' '271590' @('-high','-notablet')
  foreach($e in $i.Exes){ B-Exe $e $true }
}
function Boost-Pubg($i){
  $cf="$env:LOCALAPPDATA\TslGame\Saved\Config\WindowsNoEditor\GameUserSettings.ini"
  if(Test-Path -LiteralPath $cf){
    B-File $cf; Un-RO $cf
    $rs=Potato-Res; $n=IniPat $cf '^sg\.\w+Quality$' '0'; $n+=IniPat $cf '^(bUseVSync|MotionBlur|bMotionBlur)$' 'False'; $n+=IniPat $cf '^(ResolutionSizeX|LastUserConfirmedResolutionSizeX)$' ([string]$rs[0]); $n+=IniPat $cf '^(ResolutionSizeY|LastUserConfirmedResolutionSizeY)$' ([string]$rs[1]); $n+=IniPat $cf '^ScreenScale$' '60'
    BL "PUBG: $n graphics values lowered (lowest quality, resolution $($rs[0])x$($rs[1]) at 60 percent screen scale, no VSync, no motion blur)"
  }else{ BL 'PUBG: GameUserSettings.ini not found. Start PUBG once, then press Boost again.' }
  Boost-UeEngine "$env:LOCALAPPDATA\TslGame\Saved\Config\WindowsNoEditor\Engine.ini"
  Boost-SteamOpts 'PUBG' '578080' @('-high','-USEALLAVAILABLECORES')
  foreach($e in $i.Exes){ B-Exe $e $true }
}
function Boost-Overwatch($i){
  $cf="$env:USERPROFILE\Documents\Overwatch\Settings\Settings_v0.ini"
  B-File $cf; Un-RO $cf
  $n=IniQ $cf '^(TextureQuality|TextureFilteringQuality|ShadowDetail|ModelDetail|EffectDetail|LightingQuality|AntiAliasingQuality|RefractionQuality|DynamicReflections|LocalReflections|AmbientOcclusion|LocalFogDetail|SSAO|SoftShadows|WaterDetail)$' '0'
  $n+=IniQ $cf '^(VSync|TripleBuffering|HDRCalibrated|DepthOfField|MotionBlur)$' '0'
  BL "Overwatch 2: $n graphics values lowered (lowest quality, no VSync, no ambient occlusion, no reflections, no shadows)"
}
function Boost-Lol($i){
  $cf="$($i.Dir)\Config\game.cfg"
  if(Test-Path -LiteralPath $cf){
    B-File $cf; Un-RO $cf
    $n=IniPat $cf '^(CharacterQuality|EffectsQuality|EnvironmentQuality|ShadowQuality|GraphicsSlider|WaitForVerticalSync|AntiAliasing|CharacterInking)$' '0'
    $rs=Potato-Res; $n+=IniPat $cf '^Width$' ([string]$rs[0]); $n+=IniPat $cf '^Height$' ([string]$rs[1])
    BL "League of Legends: $n graphics values lowered (resolution $($rs[0])x$($rs[1]), very low quality, no shadows, no VSync, no anti-aliasing)"
  }else{ BL 'League of Legends: game.cfg not found. Start the game once, then press Boost again.' }
  foreach($e in $i.Exes){ B-Exe $e $true }
}
function Boost-Dota2($i){
  $rs=Potato-Res
  $st=Get-SteamInfo; $n=0
  if($st){ foreach($u in @(Get-ChildItem "$($st.Path)\userdata" -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^\d+$' })){
    $vf="$($u.FullName)\570\local\cfg\video.txt"
    if(Test-Path -LiteralPath $vf){ B-File $vf; Un-RO $vf; foreach($kv in @(@('setting.mat_vsync','0'),@('setting.mat_triplebuffered','0'),@('setting.gpu_level','0'),@('setting.cpu_level','0'),@('setting.gpu_mem_level','0'),@('setting.dota_cheap_water','1'),@('setting.mat_antialias','0'),@('setting.defaultres',[string]$rs[0]),@('setting.defaultresheight',[string]$rs[1]))){ if(KvSet $vf $kv[0] $kv[1]){ $n++ } } }
  } }
  if($n){ BL "Dota 2: $n video settings lowered (resolution $($rs[0])x$($rs[1]), lowest GPU and CPU level, cheap water, no VSync, no anti-aliasing)" }else{ BL 'Dota 2: video.txt not found. Start Dota 2 once, then press Boost again.' }
  Boost-SteamOpts 'Dota 2' '570' @('-novid','-high','-nojoy')
  foreach($e in $i.Exes){ B-Exe $e $true }
}
$PlayMap=@{roblox='roblox';fortnite='com.epicgames.launcher://apps/Fortnite?action=launch&silent=true';cs2='steam://rungameid/730';dota2='steam://rungameid/570';rust='steam://rungameid/252490';apex='steam://rungameid/1172470';pubg='steam://rungameid/578080';gta5='steam://rungameid/271590';valorant='riot:valorant';lol='riot:league_of_legends'}
function Boost-Play($id){
  try{
    $g=@($GameList | Where-Object { $_.Id -eq $id })[0]; if(-not $g){ return }
    $u=$PlayMap[$id]; if(-not $u){ return }
    if($u -eq 'roblox'){
      $bs=@('Bloxstrap','Fishstrap','Voidstrap','Lunastrap' | ForEach-Object { "$env:LOCALAPPDATA\$_\$_.exe" } | Where-Object { Test-Path -LiteralPath $_ })
      if($bs.Count){ $u=$bs[0] }else{ $u='https://www.roblox.com/home' }
    }elseif($u -like 'riot:*'){
      $rc='C:\Riot Games\Riot Client\RiotClientServices.exe'; if(-not (Test-Path -LiteralPath $rc)){ [void][Windows.MessageBox]::Show('The Riot Client was not found. Start the game from Riot as usual, Turbo will still start automatically.','Obsidian Optimizer','OK','Information'); $u=$null }else{ Start-Process $rc -ArgumentList ('--launch-product='+$u.Substring(5)),'--launch-patchline=live'; $u=$null }
    }
    $info=Find-Game $id; Boost-TurboAdd $info.Exes
    if(-not (Test-Path -LiteralPath "$AppDir\turbo-bg.flag")){ try{ $TurboT.Start() }catch{} }
    if($u){ Start-Process $u }
    Say "Launching $($g.Name). Turbo Mode starts by itself when the game opens and stops when you close it."; Wlog "PLAY $id"
  }catch{ Say "Could not launch: $($_.Exception.Message)"; Wlog "PLAY FAIL $id $($_.Exception.Message)" }
}
# ---------------- game presets (Roblox, Fortnite, CS2, Minecraft)
function GMsg($m){ [void][Windows.MessageBox]::Show($m,'Obsidian Optimizer','OK','Information') }
function Bak-Once($f){ try{ if((Test-Path -LiteralPath $f) -and -not (Test-Path -LiteralPath "$f.obsbak")){ Copy-Item -LiteralPath $f "$f.obsbak" -Force } }catch{} }
function Rbx-Dirs{
  $i=Find-Game 'roblox'; $d=@()
  foreach($e in @($i.Exes)){ $d+=(Join-Path (Split-Path $e -Parent) 'ClientSettings') }
  foreach($s in @($i.Strap)){ if($s){ $d+="$s\Modifications\ClientSettings" } }
  @($d | Select-Object -Unique)
}
function Rbx-Flag($map,$label){
  if(Boost-Running 'roblox'){ GMsg 'Close Roblox first, then try again.'; return }
  $n=0
  foreach($d in @(Rbx-Dirs)){
    try{
      if(-not (Test-Path -LiteralPath $d)){ [void](New-Item $d -ItemType Directory -Force) }
      $f="$d\ClientAppSettings.json"; Bak-Once $f; $j=$null
      if(Test-Path -LiteralPath $f){ try{ $j=Get-Content -LiteralPath $f -Raw | ConvertFrom-Json }catch{} }; if(-not $j){ $j=New-Object PSObject }
      foreach($k in $map.Keys){ if($j.PSObject.Properties[$k]){ $j.$k=$map[$k] }else{ $j | Add-Member -NotePropertyName $k -NotePropertyValue $map[$k] } }
      $j | ConvertTo-Json | Set-Content -LiteralPath $f -Encoding ASCII; $n++
    }catch{ Wlog "Rbx-Flag: $($_.Exception.Message)" }
  }
  if($n){ Wlog "PRESET roblox $label"; GMsg "Roblox: $label is set in $n location(s). It takes effect the next time Roblox starts. Bloxstrap keeps it on updates." }else{ GMsg 'Roblox was not found on this PC.' }
}
function Rbx-Clean{
  if(Boost-Running 'roblox'){ GMsg 'Close Roblox first, then try again.'; return }
  $b=0; foreach($p in "$env:LOCALAPPDATA\Roblox\rbx-storage","$env:LOCALAPPDATA\Roblox\logs","$env:TEMP\Roblox","$env:LOCALAPPDATA\Bloxstrap\Logs"){ if(Test-Path -LiteralPath $p){ foreach($x in @(Get-ChildItem -LiteralPath $p -Force -ErrorAction SilentlyContinue)){ try{ $b+=[double](Get-ChildItem -LiteralPath $x.FullName -Recurse -File -Force -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum; Remove-Item -LiteralPath $x.FullName -Recurse -Force -ErrorAction SilentlyContinue }catch{} } } }
  Wlog 'PRESET roblox clean'; GMsg ("Roblox cache and logs cleared, about {0:N0} MB freed. Roblox downloads what it needs again on the next start." -f ($b/1MB))
}
function Rbx-Reset{
  if(Boost-Running 'roblox'){ GMsg 'Close Roblox first, then try again.'; return }
  $n=0; foreach($d in @(Rbx-Dirs)){ $f="$d\ClientAppSettings.json"; if(Test-Path -LiteralPath $f){ Bak-Once $f; Remove-Item -LiteralPath $f -Force -ErrorAction SilentlyContinue; $n++ } }
  Wlog 'PRESET roblox reset'; GMsg "Roblox: $n FastFlag file(s) removed (a copy was kept as ClientAppSettings.json.obsbak). Roblox is back to its own defaults."
}
function Rbx-BackupStrap{
  $dst="$AppDir\GameBackups\Bloxstrap-"+(Get-Date -Format 'yyyyMMdd-HHmmss'); $n=0
  foreach($s in 'Bloxstrap','Fishstrap','Voidstrap','Lunastrap'){ $src="$env:LOCALAPPDATA\$s"; if(Test-Path -LiteralPath $src){ $t="$dst\$s"; [void](New-Item $t -ItemType Directory -Force); foreach($f in 'Settings.json','State.json','Config.json'){ if(Test-Path -LiteralPath "$src\$f"){ Copy-Item -LiteralPath "$src\$f" $t -Force; $n++ } }; if(Test-Path -LiteralPath "$src\Modifications"){ Copy-Item -LiteralPath "$src\Modifications" $t -Recurse -Force; $n++ } } }
  if($n){ Wlog 'PRESET bloxstrap backup'; GMsg "Bloxstrap configuration saved to $dst" }else{ GMsg 'No Bloxstrap-style launcher was found.' }
}
function Rbx-RestoreStrap{
  $last=@(Get-ChildItem "$AppDir\GameBackups" -Directory -Filter 'Bloxstrap-*' -ErrorAction SilentlyContinue | Sort-Object Name -Descending)[0]
  if(-not $last){ GMsg 'No Bloxstrap backup was found.'; return }
  if(@(Get-Process -Name 'Bloxstrap','Fishstrap','Voidstrap','Lunastrap','RobloxPlayerBeta' -ErrorAction SilentlyContinue).Count){ GMsg 'Close Roblox and the launcher first, then try again.'; return }
  foreach($s in @(Get-ChildItem $last.FullName -Directory)){ $dst="$env:LOCALAPPDATA\$($s.Name)"; if(Test-Path -LiteralPath $dst){ Copy-Item -Path "$($s.FullName)\*" -Destination $dst -Recurse -Force } }
  Wlog 'PRESET bloxstrap restore'; GMsg "Bloxstrap configuration restored from $($last.Name)"
}
function Fn-Dir{ "$env:LOCALAPPDATA\FortniteGame\Saved\Config\WindowsClient" }
function Fn-Cap($fps){
  if(Boost-Running 'fortnite'){ GMsg 'Close Fortnite first, then try again.'; return }
  $f=(Fn-Dir)+'\GameUserSettings.ini'; if(-not (Test-Path -LiteralPath $f)){ GMsg 'Fortnite settings were not found. Start Fortnite once first.'; return }
  Bak-Once $f; Un-RO $f; $v=('{0}.000000' -f $fps)
  $n=IniPat $f '^(FrameRateLimit)$' $v; $n+=IniPat $f '^(MenuFrameRateLimit|PreLobbyFrameRateLimit)$' $v
  Wlog "PRESET fortnite cap $fps"; if($n){ GMsg "Fortnite: frame rate limit set to $(if($fps -eq 0){'unlimited'}else{$fps}) ($n value(s) changed)." }else{ GMsg 'The frame rate limit was already set to that value or this Fortnite version uses another key.' }
}
function Fn-Rhi($rhi){
  if(Boost-Running 'fortnite'){ GMsg 'Close Fortnite first, then try again.'; return }
  $f=(Fn-Dir)+'\GameUserSettings.ini'; if(-not (Test-Path -LiteralPath $f)){ GMsg 'Fortnite settings were not found. Start Fortnite once first.'; return }
  Bak-Once $f; Un-RO $f; $fl='sm5'; if($rhi -eq 'dx12'){ $fl='sm6' }
  $n=IniPat $f '^PreferredRHI$' $rhi; $n+=IniPat $f '^PreferredFeatureLevel$' $fl
  Wlog "PRESET fortnite $rhi"; if($n){ GMsg "Fortnite: renderer set to $($rhi.ToUpper()) ($n value(s) changed). DirectX 11 is usually the faster choice on weaker PCs, DirectX 12 on new graphics cards." }else{ GMsg 'The renderer was already set to that or this Fortnite version stores it differently.' }
}
function Fn-Backup{
  $d=Fn-Dir; if(-not (Test-Path -LiteralPath $d)){ GMsg 'Fortnite settings were not found.'; return }
  $dst="$AppDir\GameBackups\Fortnite-manual-"+(Get-Date -Format 'yyyyMMdd-HHmmss'); [void](New-Item $dst -ItemType Directory -Force)
  foreach($f in 'GameUserSettings.ini','Engine.ini','Input.ini'){ if(Test-Path -LiteralPath "$d\$f"){ Copy-Item -LiteralPath "$d\$f" $dst -Force } }
  Wlog 'PRESET fortnite backup'; GMsg "Fortnite configuration saved to $dst"
}
function Fn-Restore{
  $last=@(Get-ChildItem "$AppDir\GameBackups" -Directory -Filter 'Fortnite-manual-*' -ErrorAction SilentlyContinue | Sort-Object Name -Descending)[0]
  if(-not $last){ GMsg 'No manual Fortnite backup was found.'; return }
  if(Boost-Running 'fortnite'){ GMsg 'Close Fortnite first, then try again.'; return }
  Copy-Item -Path "$($last.FullName)\*" -Destination (Fn-Dir) -Force; Wlog 'PRESET fortnite restore'; GMsg "Fortnite configuration restored from $($last.Name)"
}
function Fn-Reset{
  if(Boost-Running 'fortnite'){ GMsg 'Close Fortnite first, then try again.'; return }
  if([Windows.MessageBox]::Show('Reset the Fortnite settings to default? A backup copy is saved first. Fortnite builds fresh settings on the next start.','Obsidian Optimizer','YesNo','Question') -ne 'Yes'){ return }
  Fn-Backup; $d=Fn-Dir; foreach($f in 'GameUserSettings.ini','Engine.ini'){ if(Test-Path -LiteralPath "$d\$f"){ Un-RO "$d\$f"; Remove-Item -LiteralPath "$d\$f" -Force -ErrorAction SilentlyContinue } }
  Wlog 'PRESET fortnite reset'; GMsg 'Fortnite settings reset. Use Fortnite restore on this page to go back to your backup.'
}
function Cs2-Cap($fps){
  $d=Find-SteamApp 'Counter-Strike Global Offensive'; if(-not $d){ GMsg 'Counter-Strike 2 was not found.'; return }
  $f="$d\game\csgo\cfg\autoexec.cfg"; $dir=Split-Path $f -Parent; if(-not (Test-Path -LiteralPath $dir)){ GMsg 'The CS2 cfg folder was not found.'; return }
  Bak-Once $f; $lines=@(); if(Test-Path -LiteralPath $f){ Un-RO $f; $lines=@(Get-Content -LiteralPath $f | Where-Object { $_ -notmatch '^\s*fps_max\s' }) }
  $lines+="fps_max $fps"; Set-Content -LiteralPath $f -Value $lines -Encoding ASCII
  Wlog "PRESET cs2 cap $fps"; GMsg "CS2: autoexec.cfg now sets fps_max $fps. For the autoexec to load, add +exec autoexec to the CS2 launch options (the Game Booster adds it)."
}
function Mc-Memory{
  $f="$env:APPDATA\.minecraft\launcher_profiles.json"; if(-not (Test-Path -LiteralPath $f)){ GMsg 'The Minecraft launcher profiles file was not found.'; return }
  if(Get-Process -Name 'MinecraftLauncher','javaw' -ErrorAction SilentlyContinue){ GMsg 'Close Minecraft and its launcher first, then try again.'; return }
  $gb=[Math]::Max(2,[Math]::Min(8,[int][Math]::Round($HwRamGB/4))); $ja="-Xmx$($gb)G -Xms$($gb)G -XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=200 -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M -XX:G1ReservePercent=20 -XX:G1HeapWastePercent=5 -XX:G1MixedGCCountTarget=4 -XX:InitiatingHeapOccupancyPercent=15"
  Bak-Once $f; $j=Get-Content -LiteralPath $f -Raw | ConvertFrom-Json; $n=0
  foreach($p in @($j.profiles.PSObject.Properties)){ if($p.Value.PSObject.Properties['javaArgs']){ $p.Value.javaArgs=$ja }else{ $p.Value | Add-Member -NotePropertyName javaArgs -NotePropertyValue $ja }; $n++ }
  $j | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $f -Encoding UTF8
  Wlog 'PRESET minecraft memory'; GMsg "Minecraft Java: $gb GB of memory and smoother garbage collection set for $n profile(s). Use Minecraft restore to go back."
}
function Mc-Restore{
  $f="$env:APPDATA\.minecraft\launcher_profiles.json"
  if(Test-Path -LiteralPath "$f.obsbak"){ if(Get-Process -Name 'MinecraftLauncher','javaw' -ErrorAction SilentlyContinue){ GMsg 'Close Minecraft and its launcher first.'; return }; Copy-Item -LiteralPath "$f.obsbak" $f -Force; Wlog 'PRESET minecraft restore'; GMsg 'Minecraft launcher profiles restored.' }else{ GMsg 'No Minecraft backup was found.' }
}
# ---------------- app debloat (Steam, Epic Games, Discord, Microsoft Store)
function Db-File($a){ "$AppDir\debloat-$a.json" }
function Db-Load($a){
  $f=Db-File $a
  if(Test-Path -LiteralPath $f){ try{ $s=Get-Content -LiteralPath $f -Raw | ConvertFrom-Json; foreach($p in 'Reg','Tasks','Run','Files','Created'){ if(-not $s.PSObject.Properties[$p]){ Add-Member -InputObject $s -NotePropertyName $p -NotePropertyValue @() } }; return $s }catch{} }
  [pscustomobject]@{Reg=@();Tasks=@();Run=@();Files=@();Created=@()}
}
function Db-Save($a,$s){ $s | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath (Db-File $a) -Encoding UTF8 }
function Db-Set($s,$k,$n,$v,$t){ try{ if(-not (Test-Path -LiteralPath $k)){ [void](New-Item -Path $k -Force) }; return (Turbo-Reg $s $k $n $v $t) }catch{ return $false } }
function Db-Run($s,$rx){
  $k='HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'; $c=0; $p=Get-ItemProperty -LiteralPath $k -ErrorAction SilentlyContinue
  if($p){ foreach($x in @($p.PSObject.Properties | Where-Object { $_.Name -notmatch '^PS' -and $_.Name -match $rx })){ $s.Run=@($s.Run)+[pscustomobject]@{Name=$x.Name;Value=[string]$x.Value}; Remove-ItemProperty -LiteralPath $k -Name $x.Name -ErrorAction SilentlyContinue; $c++ } }
  $c
}
function Db-Tasks($s,$rx){
  $c=0
  foreach($t in @(Get-ScheduledTask -ErrorAction SilentlyContinue | Where-Object { ($_.TaskName -match $rx -or $_.TaskPath -match $rx) -and $_.State -ne 'Disabled' })){ try{ [void](Disable-ScheduledTask -TaskName $t.TaskName -TaskPath $t.TaskPath -ErrorAction Stop); $s.Tasks=@($s.Tasks)+[pscustomobject]@{N=$t.TaskName;P=$t.TaskPath}; $c++ }catch{} }
  $c
}
function Db-Clean($paths){
  $b=[double]0
  foreach($p in $paths){ if(Test-Path -LiteralPath $p){ foreach($x in @(Get-ChildItem -LiteralPath $p -Force -ErrorAction SilentlyContinue)){ try{ $b+=[double](Get-ChildItem -LiteralPath $x.FullName -Recurse -File -Force -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum; Remove-Item -LiteralPath $x.FullName -Recurse -Force -ErrorAction SilentlyContinue }catch{} } } }
  [Math]::Round($b/1MB,0)
}
function Db-FileBak($s,$f){ if(Test-Path -LiteralPath $f){ Bak-Once $f; if(@($s.Files) -notcontains $f){ $s.Files=@($s.Files)+$f } } }
function Db-Ask($names,$label){
  if(Get-Process -Name $names -ErrorAction SilentlyContinue){
    if([Windows.MessageBox]::Show("$label is running. Close it now so the changes can be made?",'Obsidian Optimizer','YesNo','Question') -ne 'Yes'){ return $false }
    Get-Process -Name $names -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue; Start-Sleep -Seconds 2
  }
  $true
}
function Db-Finish($app,$title,$s,$lines){
  Db-Save $app $s; Wlog "DEBLOAT $app"; Say "$title done"
  Show-Out $title (($lines -join "`n")+"`n`nEverything above can be undone with the undo button of this app on the same page.")
}
function Db-Undo($app,$title){
  $f=Db-File $app; if(-not (Test-Path -LiteralPath $f)){ GMsg "There is nothing to undo for $title."; return }
  $s=Db-Load $app; $n=0
  foreach($r in @($s.Reg)){ try{ if($r.Ex){ if($r.T -eq 'S'){ [void](New-ItemProperty -LiteralPath $r.K -Name $r.N -Value ([string]$r.Old) -PropertyType String -Force) }else{ [void](New-ItemProperty -LiteralPath $r.K -Name $r.N -Value ([int]$r.Old) -PropertyType DWord -Force) } }else{ Remove-ItemProperty -LiteralPath $r.K -Name $r.N -ErrorAction SilentlyContinue }; $n++ }catch{} }
  foreach($r in @($s.Run)){ try{ [void](New-ItemProperty -LiteralPath 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run' -Name $r.Name -Value ([string]$r.Value) -PropertyType String -Force); $n++ }catch{} }
  foreach($t in @($s.Tasks)){ try{ [void](Enable-ScheduledTask -TaskName $t.N -TaskPath $t.P -ErrorAction Stop); $n++ }catch{} }
  foreach($fl in @($s.Files)){ try{ if(Test-Path -LiteralPath "$fl.obsbak"){ Copy-Item -LiteralPath "$fl.obsbak" $fl -Force; Remove-Item -LiteralPath "$fl.obsbak" -Force; $n++ } }catch{} }
  foreach($c in @($s.Created)){ try{ Remove-Item -LiteralPath $c -Force -ErrorAction SilentlyContinue; $n++ }catch{} }
  Remove-Item -LiteralPath $f -Force -ErrorAction SilentlyContinue; Wlog "DEBLOAT UNDO $app"
  GMsg "$title undone: $n change(s) restored. Cleared caches and removed apps cannot come back, they are rebuilt or reinstalled by the app itself."
}
function Steam-Debloat{
  try{
    $sp=(Get-ItemProperty 'HKCU:\Software\Valve\Steam' -ErrorAction SilentlyContinue).SteamPath
    if(-not $sp){ GMsg 'Steam was not found on this PC.'; return }; $sp=($sp -replace '/','\')
    if(-not (Db-Ask @('steam','steamwebhelper','steamservice') 'Steam')){ return }
    Say 'Steam debloat...'; Flush; $s=Db-Load 'steam'; $o=@()
    $o+="Autostart: $(Db-Run $s '^Steam$') entry removed, Steam no longer starts with Windows"
    $n=0; foreach($v in 'GPUAccelWebViews','SmoothScrollWebViews','H264HWAccel','DWriteEnable'){ if(Db-Set $s 'HKCU:\Software\Valve\Steam' $v 0 'D'){ $n++ } }
    $o+="Interface: $n web view options switched off (GPU acceleration, smooth scrolling, hardware video decoding, DirectWrite)"
    $ifeo='HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options'
    [void](Db-Set $s "$ifeo\steamwebhelper.exe\PerfOptions" 'CpuPriorityClass' 5 'D'); $o+='Priority: the Steam web helper runs at below normal priority, the Steam window never competes with your game'
    $mb=Db-Clean @("$sp\htmlcache","$env:LOCALAPPDATA\Steam\htmlcache","$sp\appcache\httpcache","$sp\logs","$sp\dumps","$sp\steamapps\temp")
    $o+="Cleaned: browser cache, HTTP cache, logs, crash dumps and temp files, about $mb MB freed"
    try{ $ws=New-Object -ComObject WScript.Shell; $lp=[Environment]::GetFolderPath('Desktop')+'\Steam (light).lnk'; $l=$ws.CreateShortcut($lp); $l.TargetPath="$sp\steam.exe"; $l.Arguments='-nofriendsui -nochatui -silent'; $l.WorkingDirectory=$sp; $l.Save(); $s.Created=@($s.Created)+$lp; $o+='Shortcut: "Steam (light)" on the desktop starts Steam without the friends list and chat window, minimized' }catch{}
    Db-Finish 'steam' 'Steam debloat' $s $o
  }catch{ GMsg "Steam debloat failed: $($_.Exception.Message)" }
}
function Epic-Debloat{
  try{
    $ld="$env:LOCALAPPDATA\EpicGamesLauncher"; if(-not (Test-Path -LiteralPath $ld)){ GMsg 'The Epic Games Launcher was not found on this PC.'; return }
    if(-not (Db-Ask @('EpicGamesLauncher','EpicWebHelper') 'The Epic Games Launcher')){ return }
    Say 'Epic Games debloat...'; Flush; $s=Db-Load 'epic'; $o=@()
    $o+="Autostart: $(Db-Run $s 'Epic') entry removed, the launcher no longer starts with Windows"
    $o+="Scheduled tasks: $(Db-Tasks $s 'Epic') Epic task(s) switched off"
    $ifeo='HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options'
    [void](Db-Set $s "$ifeo\EpicWebHelper.exe\PerfOptions" 'CpuPriorityClass' 5 'D'); $o+='Priority: the Epic web helper runs at below normal priority'
    $paths=@("$ld\Saved\Logs","$ld\Saved\Crashes","$ld\Saved\Config\CrashReportClient"); foreach($w in @(Get-ChildItem "$ld\Saved" -Directory -Filter 'webcache*' -ErrorAction SilentlyContinue)){ $paths+=$w.FullName }
    $mb=Db-Clean $paths; $o+="Cleaned: web cache, logs and crash reports, about $mb MB freed"
    $o+='Not touched on purpose: Epic Online Services and the anti-cheat service, games like Fortnite need them.'
    Db-Finish 'epic' 'Epic Games debloat' $s $o
  }catch{ GMsg "Epic Games debloat failed: $($_.Exception.Message)" }
}
function Discord-Debloat{
  try{
    $dirs=@('discord','discordptb','discordcanary','discorddevelopment') | ForEach-Object { "$env:APPDATA\$_" } | Where-Object { Test-Path -LiteralPath $_ }
    if(-not $dirs.Count){ GMsg 'Discord was not found on this PC.'; return }
    if(-not (Db-Ask @('Discord','DiscordPTB','DiscordCanary') 'Discord')){ return }
    Say 'Discord debloat...'; Flush; $s=Db-Load 'discord'; $o=@()
    $o+="Autostart: $(Db-Run $s 'Discord') entry removed, Discord no longer starts with Windows"
    $n=0; $mb=0
    foreach($d in $dirs){
      $f="$d\settings.json"
      if(Test-Path -LiteralPath $f){ try{ Db-FileBak $s $f; $j=Get-Content -LiteralPath $f -Raw | ConvertFrom-Json; foreach($kv in @(@('OPEN_ON_STARTUP',$false),@('START_MINIMIZED',$true),@('MINIMIZE_TO_TRAY',$true),@('enableHardwareAcceleration',$false))){ if($j.PSObject.Properties[$kv[0]]){ $j.($kv[0])=$kv[1] }else{ $j | Add-Member -NotePropertyName $kv[0] -NotePropertyValue $kv[1] }; $n++ }; $j | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $f -Encoding UTF8 }catch{} }
      $mb+=Db-Clean @("$d\Cache","$d\Code Cache","$d\GPUCache","$d\DawnCache","$d\Crashpad","$d\logs","$d\Service Worker\CacheStorage","$d\Service Worker\ScriptCache")
    }
    $o+="Settings: $n options set (no start with Windows, starts minimized to the tray, hardware acceleration off so Discord does not use your GPU while you game)"
    $o+="Cleaned: cache, code cache, GPU cache, service worker cache, crash data and logs, about $mb MB freed (Discord keeps your login)"
    $o+='Not touched: voice and video settings, and the in-game overlay, turn the overlay off inside Discord under Game Overlay if you do not use it.'
    Db-Finish 'discord' 'Discord debloat' $s $o
  }catch{ GMsg "Discord debloat failed: $($_.Exception.Message)" }
}
function Store-Debloat{
  try{
    Say 'Microsoft Store debloat...'; Flush; $s=Db-Load 'store'; $o=@(); $pol='HKLM:\SOFTWARE\Policies\Microsoft\WindowsStore'
    $n=0; foreach($kv in @(@('AutoDownload',2),@('DisableOSUpgrade',1))){ if(Db-Set $s $pol $kv[0] $kv[1] 'D'){ $n++ } }
    $o+="Policy: $n Store settings set (no automatic app updates, no Windows upgrade offers)"
    $bg='HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications'; $m=0
    foreach($pf in 'Microsoft.WindowsStore_8wekyb3d8bbwe','Microsoft.StorePurchaseApp_8wekyb3d8bbwe'){ foreach($v in 'Disabled','DisabledByUser'){ if(Db-Set $s "$bg\$pf" $v 1 'D'){ $m++ } } }
    $nt='HKCU:\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings\Microsoft.WindowsStore_8wekyb3d8bbwe!App'; if(Db-Set $s $nt 'Enabled' 0 'D'){ $m++ }
    $o+="Background: $m values set, the Store and the purchase app can no longer run or notify in the background"
    $o+="Scheduled tasks: $(Db-Tasks $s '\\Microsoft\\Windows\\WS\\') Store maintenance and license task(s) switched off"
    $mb=Db-Clean @("$env:LOCALAPPDATA\Packages\Microsoft.WindowsStore_8wekyb3d8bbwe\LocalCache","$env:LOCALAPPDATA\Packages\Microsoft.WindowsStore_8wekyb3d8bbwe\TempState"); $o+="Cleaned: Store cache, about $mb MB freed"
    $rm=[Windows.MessageBox]::Show("Also remove the unused and promoted Microsoft Store apps?`n`nThis covers Candy Crush, Disney+, TikTok, Instagram, Facebook, Netflix, Prime Video, LinkedIn, Xbox legacy app, Cortana, News, Weather, Solitaire, Feedback Hub, Maps, Groove and Movies, Office hub, Skype, Teams (consumer), Clipchamp, Mixed Reality, 3D Viewer, Phone Link, To Do, Power Automate and the Bing apps.`n`nXbox identity, Gaming Services, the Store, Photos, Calculator and Notepad stay. Removed apps can be reinstalled from the Store later, but not by the undo button.",'Obsidian Optimizer','YesNo','Warning')
    if($rm -eq 'Yes'){
      $pat='Microsoft.XboxApp','Microsoft.549981C3F5F10','Microsoft.BingNews','Microsoft.BingWeather','Microsoft.BingFinance','Microsoft.BingSports','Microsoft.BingSearch','Microsoft.GetHelp','Microsoft.Getstarted','Microsoft.MicrosoftOfficeHub','Microsoft.MicrosoftSolitaireCollection','Microsoft.People','Microsoft.WindowsFeedbackHub','Microsoft.WindowsMaps','Microsoft.ZuneMusic','Microsoft.ZuneVideo','Microsoft.YourPhone','Microsoft.Todos','Microsoft.PowerAutomateDesktop','Clipchamp.Clipchamp','Microsoft.SkypeApp','Microsoft.MixedReality.Portal','Microsoft.Microsoft3DViewer','Microsoft.Print3D','Microsoft.OneConnect','Microsoft.Messaging','Microsoft.Windows.DevHome','Microsoft.OutlookForWindows','MicrosoftTeams','MSTeams','*CandyCrush*','*king.com*','*Disney*','*TikTok*','*Instagram*','*Facebook*','*Twitter*','*Netflix*','*PrimeVideo*','*LinkedIn*','*Hulu*','*Duolingo*','*Pinterest*','*Flipboard*'
      $c=0; foreach($pn in $pat){ foreach($pk in @(Get-AppxPackage -AllUsers -Name $pn -ErrorAction SilentlyContinue)){ try{ Remove-AppxPackage -Package $pk.PackageFullName -AllUsers -ErrorAction Stop; $c++ }catch{ try{ Remove-AppxPackage -Package $pk.PackageFullName -ErrorAction Stop; $c++ }catch{} } }; foreach($pv in @(Get-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -like $pn })){ try{ [void](Remove-AppxProvisionedPackage -Online -PackageName $pv.PackageName -ErrorAction Stop) }catch{} } }
      $o+="Apps: $c unused or promoted app package(s) removed, they will not come back for new users either"
    }else{ $o+='Apps: removal skipped' }
    Db-Finish 'store' 'Microsoft Store debloat' $s $o
  }catch{ GMsg "Microsoft Store debloat failed: $($_.Exception.Message)" }
}
function Boost-All{
  $found=@(); foreach($g in $GameList){ if((Find-Game $g.Id).Found -and -not (Boost-Running $g.Id)){ $found+=$g } }
  if(-not $found.Count){ [void][Windows.MessageBox]::Show('No installed game that is closed was found.','Obsidian Optimizer','OK','Information'); return }
  $msg="Boost ALL of these games for maximum performance?`n`n"+(($found | ForEach-Object { $_.Name }) -join "`n")+"`n`nPOTATO MODE: this sets the lowest possible graphics in every game, lowers the resolution to about 720p and edits their hidden config files. The games will look blurry and flat but run as fast as possible. Everything is backed up and Restore all undoes it."
  if([Windows.MessageBox]::Show($msg,'Obsidian Optimizer','YesNo','Warning') -ne 'Yes'){ return }
  $log=@(); $ok=0
  foreach($g in $found){ try{ Say "Boosting $($g.Name)..."; Flush; $r=Boost-Core $g.Id $false; $log+="=== $($g.Name) ==="; $log+=$r; $log+=''; $ok++ }catch{ $log+="=== $($g.Name) failed: $($_.Exception.Message) ===" } }
  Wlog "BOOST ALL $ok"; Say "$ok games boosted."; Show-Out "$ok games boosted" (($log -join "`n")+"`nUse Restore all to go back."); Mgr-Load 'Booster'
}
function Restore-All{
  $db=Boost-Db; $ids=@($db.Keys); if(-not $ids.Count){ [void][Windows.MessageBox]::Show('There is nothing to restore.','Obsidian Optimizer','OK','Information'); return }
  if([Windows.MessageBox]::Show("Restore the original settings of all $($ids.Count) boosted games?",'Obsidian Optimizer','YesNo','Question') -ne 'Yes'){ return }
  $n=0; $skip=@()
  foreach($id in $ids){ if(Boost-Running $id){ $skip+=$id; continue }; try{ $n+=Boost-Restore $id }catch{} }
  Wlog "BOOST RESTORE ALL $n"; $m="$n changes restored."; if($skip.Count){ $m+=" $($skip.Count) game(s) were running and were skipped, close them and press Restore all again." }
  Say $m; Mgr-Load 'Booster'
}
function Boost-Core($id,$unused){
  $db=Boost-Db; $rec=$db[$id]; $script:BoostLog=@(); $script:BDone=@{}
  if($rec){ $script:Ops=@($rec.Ops); $script:BDir=[string]$rec.Dir; foreach($op in $script:Ops){ if($op.Kind -eq 'file'){ $script:BDone[$op.Path]=1 } } }
  else{ $script:Ops=@(); $script:BDir=Join-Path $BackRoot ("$id\"+(Get-Date -Format yyyyMMdd-HHmmss)); [void](New-Item $script:BDir -ItemType Directory -Force) }
  if($id -like 'custom:*'){
    if(-not $rec -or -not (Test-Path -LiteralPath ([string]$rec.Exe))){ throw 'The game file was not found.' }
    B-Exe ([string]$rec.Exe) $true; Boost-TurboAdd @([string]$rec.Exe); $db[$id]=@{Date=(Get-Date).ToString('yyyy-MM-dd HH:mm');Dir=$script:BDir;Ops=@($script:Ops);Name=[string]$rec.Name;Exe=[string]$rec.Exe}; Boost-SaveDb $db; return $script:BoostLog
  }
  $info=Find-Game $id; if(-not $info.Found){ throw 'The game was not found on this PC.' }
  switch($id){ 'fortnite'{ Boost-Fortnite $info } 'cs2'{ Boost-Cs2 $info } 'minecraft'{ Boost-Minecraft $info } 'valorant'{ Boost-Valorant $info } 'roblox'{ Boost-Roblox $info } 'apex'{ Boost-Apex $info } 'rust'{ Boost-Rust $info } 'gta5'{ Boost-Gta5 $info } 'pubg'{ Boost-Pubg $info } 'overwatch'{ Boost-Overwatch $info } 'lol'{ Boost-Lol $info } 'dota2'{ Boost-Dota2 $info } }
  Boost-TurboAdd $info.Exes
  $db[$id]=@{Date=(Get-Date).ToString('yyyy-MM-dd HH:mm');Dir=$script:BDir;Ops=@($script:Ops)}; Boost-SaveDb $db
  $script:BoostLog
}
function Boost-Restore($id){
  $db=Boost-Db; $rec=$db[$id]; if(-not $rec){ throw 'There is nothing to restore for this game.' }
  $ops=@($rec.Ops); [array]::Reverse($ops); $n=0
  foreach($op in $ops){
    try{
      if($op.Kind -eq 'file'){
        if($op.Existed){ if(Test-Path -LiteralPath $op.Backup){ Un-RO $op.Path; Copy-Item -LiteralPath $op.Backup -Destination $op.Path -Force; $n++ } }
        else{ Remove-Item -LiteralPath $op.Path -Force -ErrorAction SilentlyContinue; $n++ }
      }elseif($op.Kind -eq 'reg'){ if($op.Existed){ RegSetX $op.Key $op.Name $op.Old $op.OldType }else{ RegDelX $op.Key $op.Name }; $n++ }
    }catch{ Wlog "BOOST restore: $($_.Exception.Message)" }
  }
  $db.Remove($id); Boost-SaveDb $db; $n
}
function Boost-Reapply{
  $db=Boost-Db; $n=0
  foreach($id in @($db.Keys)){ if(-not (Boost-Running $id)){ try{ [void](Boost-Core $id $true); $n++; Wlog "BOOST re-applied: $id" }catch{ Wlog "BOOST re-apply $id : $($_.Exception.Message)" } } }
  $n
}
# ---------------- saved profile: what the user applied, so it can be re-applied when Windows resets it
$ProfFile="$AppDir\profile.json"; $NoReapplyFlag="$AppDir\noreapply.flag"; $TaskName='ObsidianOptimizerEnforce'
function Get-Profile{ try{ if(Test-Path $ProfFile){ $j=Get-Content $ProfFile -Raw | ConvertFrom-Json; if($null -ne $j){ return @($j | ForEach-Object { if($IdMap.ContainsKey([string]$_)){ $IdMap[[string]$_] }else{ $_ } }) } } }catch{}; @() }
function Save-Profile($ids){ try{ ConvertTo-Json -InputObject @($ids) | Set-Content $ProfFile -Encoding UTF8 }catch{ Wlog "Profile save: $($_.Exception.Message)" } }
function Profile-Set($id,$on){ $p=@(Get-Profile); if($on){ if($p -notcontains $id){ $p+=$id } }else{ $p=@($p | Where-Object { $_ -ne $id }) }; Save-Profile $p }
function Enforce-Profile{
  $prof=@(Get-Profile); if($prof.Count -eq 0){ return 0 }
  $n=0
  foreach($id in $prof){
    $t=@($Vis | Where-Object { $_.Id -eq $id })[0]; if(-not $t -or $t.Type -eq 'A'){ continue }
    if($t.Type -eq 'C' -and -not $t.P[2]){ $need=($t.P[0] -notmatch '^(Disable-WindowsOptionalFeature|DISM|fsutil|bcdedit)' -and $t.P[0] -notmatch 'NetAdapter') }else{ $need=-not (IsOn $t) }
    if($need){ try{ Do-Apply $t; $t.Cur=$true; $t.Want=$true; $n++; Wlog "ENFORCE re-applied: $($t.Id)" }catch{ Wlog "ENFORCE FAIL $($t.Id): $($_.Exception.Message)" } }
  }
  $n
}
if($env:OBS_MODE -eq 'enforce'){
  try{ Load-State; $n=Enforce-Profile; try{ [void](Boost-Reapply) }catch{}; Wlog "ENFORCE run finished: $n re-applied" }catch{ Wlog "ENFORCE ERR $($_.Exception.Message)" }
  exit
}
function Update-Core{
  $bat=$env:OBS_BAT; if(-not $bat -or -not (Test-Path $bat)){ throw 'The launcher path is unknown. Start the app from the .bat file or its shortcut.' }
  $txt=[IO.File]::ReadAllText($bat); $i=$txt.IndexOf('#PS'+'START'); if($i -lt 0){ throw 'Could not read the script.' }
  [IO.File]::WriteAllText("$AppDir\core.ps1",$txt.Substring($i),[Text.Encoding]::ASCII)
}
function Install-Enforcer{
  Update-Core
  & icacls.exe $AppDir /inheritance:r /grant:r '*S-1-5-32-544:(OI)(CI)F' '*S-1-5-18:(OI)(CI)F' '*S-1-5-32-545:(OI)(CI)RX' | Out-Null
  $core="$AppDir\core.ps1"; $arg='-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "$env:OBS_MODE=''enforce''; & ''{0}''"' -f $core
  $act=New-ScheduledTaskAction -Execute 'powershell.exe' -Argument $arg
  $t1=New-ScheduledTaskTrigger -AtLogOn -User "$env:USERDOMAIN\$env:USERNAME"
  $t2=New-ScheduledTaskTrigger -Once -At ((Get-Date).AddMinutes(10)) -RepetitionInterval (New-TimeSpan -Hours 4) -RepetitionDuration (New-TimeSpan -Days 3650)
  $pr=New-ScheduledTaskPrincipal -UserId "$env:USERDOMAIN\$env:USERNAME" -LogonType Interactive -RunLevel Highest
  $st=New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 15)
  [void](Register-ScheduledTask -TaskName $TaskName -Action $act -Trigger @($t1,$t2) -Principal $pr -Settings $st -Description 'Re-applies the tweaks saved by Obsidian Optimizer' -Force)
}
function Uninstall-Enforcer{ Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false -ErrorAction SilentlyContinue; Remove-Item "$AppDir\core.ps1" -Force -ErrorAction SilentlyContinue }
function Install-TurboWatch{
  & icacls.exe $AppDir /inheritance:r /grant:r '*S-1-5-32-544:(OI)(CI)F' '*S-1-5-18:(OI)(CI)F' '*S-1-5-32-545:(OI)(CI)RX' | Out-Null
  $f="$AppDir\turbo-watch.ps1"
  $loop=@('while($true){','  try{ Turbo-Step }catch{}','  Start-Sleep -Seconds 5','}')
  $body="`$AppDir='$AppDir'`r`n"+$TurboPre+"`r`n"+($loop -join "`r`n")+"`r`n"
  [IO.File]::WriteAllText($f,$body,[Text.Encoding]::ASCII)
  $arg='-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "'+$f+'"'
  $act=New-ScheduledTaskAction -Execute 'powershell.exe' -Argument $arg
  $trg=New-ScheduledTaskTrigger -AtLogOn -User "$env:USERDOMAIN\$env:USERNAME"
  $pr=New-ScheduledTaskPrincipal -UserId "$env:USERDOMAIN\$env:USERNAME" -LogonType Interactive -RunLevel Highest
  $st=New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit ([TimeSpan]::Zero) -RestartCount 5 -RestartInterval (New-TimeSpan -Minutes 1) -MultipleInstances IgnoreNew
  [void](Register-ScheduledTask -TaskName 'ObsidianTurboWatch' -Action $act -Trigger $trg -Principal $pr -Settings $st -Description 'Starts Turbo Mode when a game starts and stops it when the game closes' -Force)
  Set-Content -LiteralPath "$AppDir\turbo-bg.flag" -Value 1
  try{ $script:TurboT.Stop() }catch{}
  Start-ScheduledTask -TaskName 'ObsidianTurboWatch'
}
function Remove-TurboWatch{
  Unregister-ScheduledTask -TaskName 'ObsidianTurboWatch' -Confirm:$false -ErrorAction SilentlyContinue
  foreach($q in @(Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" -ErrorAction SilentlyContinue | Where-Object { $_.CommandLine -like '*turbo-watch.ps1*' })){ Stop-Process -Id $q.ProcessId -Force -ErrorAction SilentlyContinue }
  Remove-Item "$AppDir\turbo-watch.ps1","$AppDir\turbo-bg.flag" -Force -ErrorAction SilentlyContinue
  if(Test-Path -LiteralPath "$AppDir\turbo-auto.flag"){ try{ $script:TurboT.Start() }catch{} }
}

# ---------------------------------------------------------------- UI
$IcoB64='AAABAAcAEBAAAAAAIAD7AgAAdgAAABgYAAAAACAA3gQAAHEDAAAgIAAAAAAgAIwGAABPCAAAMDAAAAAAIAAiCwAA2w4AAEBAAAAAACAAtQ8AAP0ZAACAgAAAAAAgACcjAACyKQAAAAAAAAAAIADbTAAA2UwAAIlQTkcNChoKAAAADUlIRFIAAAAQAAAAEAgGAAAAH/P/YQAAAsJJREFUeJyNk89vVHUUxT/3+77vzY9kWp2JZUxaCwmdBBtIwEbcEZtSiBvYuNIm8gdIGpoQV4QNQTYE4p8ABqNhwRJpE1zZ1uoCaDeKsdJOJto28+IMnTff977XRaem7cq7Pufee849VwAD+PPnP+n749XKhHdpOcNj1Ah7yovXAIMJ7dbg20fnZme/i4Ed0LET751uN+N7ziUjqsA+6p5SEIEwzP3W31+eev58cV7OnLnwxsvfnz3rJsmQqqa9jXQvTwBEEBEBPKo2zOXWDg+/e8I2/l6dyNJ0SFUzEbG7JGMMO3hQVba3t3HOoYopFPKZsXbwr821s9a7tKIHJhpjaLVaOJcCSi6Xp1YboVo9RBSFLC39wnano2RasSKS7VVtraXZbDI+/iFTU5+iqnQ6HVZWVmi12jjnuHJlmhs3vhQ1mlnVXYmCiFCv17l48QIPH36LMQaALMs4d+4j5ua+Z3x8kiNHDtPtdjHG7mg2IiTOYYzh8uXPmZmZBiBJulgbEAQBly59Rrn8JpOTk1y7dp0oiiDzmCAwOJdSKBS4desm9foaCwuLGGOIopA4jllYWKRYLDA09A5Xr35BkiSEocX7DIsB57rMzExz//7XPH06Rxz/w9jYGBsbGzQaDdrt19y9+xVLSz9TqZRRVbzu+G596jWKcuTzeWq1GqOjo5RKJR48+Ib19TqVSoX5+XmWl5cZGHiLNE1R3T2aqBUxgaJ6+/YdTp06iXOORqPB6uqfdDqdnpFCsVgkTdN9uVT1gQXZtNZKq9Xi8eMnvahG5PM5SqXSf9O89/tSLSAmtJu2Wh2ebb+O10JrB8O+UgoYVVX1nvQAqZcXLyLW2HB9oDL4RACOH3//gzjeuudccvT/PVP0sq+vPPXixU8/Su95/MTEx/2v6r+e9S4r99AH2ogCmDDYqo4Mz/7w6FETMP8CE8A8hSdBRBIAAAAASUVORK5CYIKJUE5HDQoaCgAAAA1JSERSAAAAGAAAABgIBgAAAOB3PfgAAASlSURBVHicnZZbbFRFGMd/M+d0z569l20KixGxQDAKBmgitCaiYNBADMG0EaIJD7z4QEiEqJFLqGgkUMAHFCEmPgAhGgIogRRfxAcUCUjVEpOuSSFp7HZloXvrHvZsz4wP24tYqaT/ZF7mzPy+M9/3n4tgTBJQAK2tG6bcKeVtHPB8Q4IJZLimxoZ4IOKcPPnFXdD3sUYmS0AtaGxeWcxnN5Xd8tNa6QBoMTZkQmkhhOOzrN+i4SkHr1+/dG6EKaDVgJPek/MadxTy2V3lew5a64eBjpMQAsuyCUejbb/fuP4+tBoCYNGippduZ/664JSKnpTGyIomI6WUp+1AyIzXT1v5y7UfOqQQglwu+075nqOlNDRgUM3LZJohpUH5nqPzA3ffFUIg1617s9atlOdrrcUwfMIUCFGtiZQS0zQxDGO0zzAMpJSG1lpUKu681avfiJu9mb6Q1lgTgaWsZsx1XQBM06RYLOI4DqZpYts2hmGQz+exLAvLstBa+9K5OyFTSjlhRQ3DoFAoIgQkEglAk83maGpawtKlzzFz5mNEIhFA4Dgl9u37mGQyid9vIw2pzYngpmmSy+VYvPgZtm17j4ULF+B5Htlsjlwux7Fjx7l69Rp9fX1kszlWrnyZnTu3s2ZNC7HaKVXGg+A+n4/+/n6am5s4d+4bbNse/VZXV0cqleLixe/p6rpBfX096fSfxOOv092dvM/m4+wopUQIQSqVorFxEYcPf4pt21QqFbTWaK2pVCokEgmOHPmMcDhMOp1m69btLFv2Art37yEWi6I8b/wKpJS4rku5XOajjz5kxYoXaWhoQClFTU0NAEopTLM6raGhgXg8zoED+5gx41FaWl7D8zx8vhpG1iD/CS+Xy/j9fs6ePUMkEqalZS2Dg4MADA0NjY5TSnH58k90dFzgxIlj3L59m9WrX6VSqWBZFkqNpcgEEKIKqKmp4dSprzh9+mva2/cTiUTo7k7S1LQEKSWFQoGurht0dyexLAvDkGze/DZXrlyhvr4erTVKqfuNUv2rqlv272+no+Nb2tv3MHXqI6TTaTZu3MShQ5+QyWS4c+cuWmtqa2MUCkW2bdtBJpMhkUhQqVT+0yzDNdBIKZk9exY9PT3MnfsUsViU5uYm5syZw61bt/A8xcDAAMFggFSqn9Onz1AqlYjFYg+EjwZQSmHbNm1tu9iy5S2WL1+G1ppcLk9Pz02OHj1OZ2cnrlth+vTppNNpSqUSwWAQb9gtDwyglBJaayzLIpn8g/XrNxAMBvA8D8dx8DwPv99PMBjEMAx6e3vx+XyEQqFx+f63lKeEOS1aN3hLUNZaY9s2gUBg1JaBQAAhQKmx4g2fM/8LFwI3HowOCiEEj8964rtiPvc84DHB7n5IDQEyFI5cutnTvVRqrYmG43stvy2U8hgOoifZPKU8LMuW4VjtXq01ElqNzs5LF8KRaJtth0zA0FqLyTTAsO2gGYrEPvj158vnR69Mhi/ohQuffSVfGNjkuuX5Wiu7ugUfRloLYTg+n68rEosd7Lz241nGLv1RVTuEYNWqtXWuW7IHlfdQAYLS0L74VOf8l59nhk/S0WfL3+fZOvZi10GIAAAAAElFTkSuQmCCiVBORw0KGgoAAAANSUhEUgAAACAAAAAgCAYAAABzenr0AAAGU0lEQVR4nLWXb2hUVxrGf+ecmTsTc2diJmZHcPGDNmt1Mfgn2phqAtvWSguRhZ1vQguGFLbdZcEPW5ZCPxVpl2Wru4i1mirWFlpLWaOkbmtTo9GYlF2S0EVou0bXiFlnopkxM3PvnXvOfshkNmNSamx94MK9h3Pv87x/z32hHAJQPDyoIkcZ4cx7A9D85PbVt2/dbPU8p1772jb3vHS/EGCEknetUGi4qvonJ85/3jl0L5eYudDe/uqCi32f/DmTvt3muo70tQ/GPAj3DBUCJRWWFTJ21cJDa1Zv+d277/5pcppTFG9Ee/ur4Z7znV3piVSzm88bIaUvhHggy++FMcYYrZUVCovowljv6p9v2vbhh/uygJGJREICurfv1JvpiVSz6+RdqQJCCBFgKmY/+BJCBKQKCNd13PSd8cf/dXlgL6ATiYQUAJt/0brq+r8vf3X37oQvpZI8YMzvB9r3fTtSpZYuXV7f09M1LAHuJG/+ynUdhJDmYZIDCCmN6zrcnriVAAgAuJ5Tr7XPjxVzIQRSyrI1rTXGGIQQwvd9XMetLwkw2iww88x2KSXTeosfRghBoVAgn8/jOA6FQgFjDEopbNvGsiy01oDBGLOgJGC+xMYYJicncV0XgGDQwvd9PM8lGo1SV/cIdXV1LFmyhHA4TDJ5iy++OMv16zew7UpmGjsvAUopJienSnj9+vWsXLkCEFy+fJlFixaxfXsrDQ3rsawg6XSGVCpFLpejtraWV175Azt3tnPhwkVs256/AKUUmUyGVatW8cYbu2lpaZ615+TJU7z44m+4du0/3Lx5k3w+j1KKfP4ub799iJde+jWnT/+daDQ6PwGBQIDJyUlWrnyUrq5OYrEYxphiPKeSzhhDXV0do6M3uHHjBtFotESUSkFj40aOHn2PYDBYFgI5J+M95Ol0hlwuz969bxKLxfA8DyEESimUUqWMX7HiZ7zzzsHSmud5jI6OcvhwB8bA/v1vUV1dje/73y9ASomUkrGxMdatW8O5c900Nj6G1ppgMDhrv1IK3/fZuHEDmzY1MjY2Rj6f5+OPP2LDhgaefba1KKy80ucUoJTCdV0mJtK8/vpuPvjgfTzPQ2vNXK3CGIPv+yXLbdumru4R+vsvEotV09S0hUwmQzgcRuvycp8lQClFNpuloqKCM2dOs23bVjZvbmbfvv1IKUtxh6nm4vt+KRwjI1d57bXdNDdvoaenm+PHP+Lpp5+hUChQUVFR5vpplCWhlJJcLkcsFuPs2TNcuNBHW1s7juOwbNny0r6Z1gJcuTJCZ+dJ0uk0Tz31JI7j0Nr6S/r7B6itrS15aC6UBAhEybqurk66u8/y3HPPE48vJhqN0td3ib6+SzQ2PlZy+6VL/Zw/34sxhvr6emy7kmPH3uPAgYNYlkU8HqdQKMxJPEuAVIrkf5O8/PLvyWZztLW9wJIlP8UYgzEGz/Noa3uBffv+wpUrV7h69RrxeJyGhvVks1m+/fYbstkcp051ldru95GXe0BAoeDT1NTIwMAAnpcllUqhtSYcDrN06VKWL1/G0NAQa9euZe3aNYyMXGNwcIiqqiri8TgHDhxkfHyccDj8nS7/TgFaayIRmz17/srBg28xMPAlyWSSiooKYrEYtm2Ty+UYHByio+Mwn376GbZt09TUSCo1Tk/PORzHIRKJlCXqvARUVlbS23uBJ57YSkvLFmpqFpHP5xkdHeXrr79hZGSEdDpDMBggEomQy+U4dux9pJREIpEZp939o6wKtNbYdiXJZJIjR47i+1N1HwgECIdDWJbF4sXxsjZcXV1dep7vkV4SIKTITv8pT3e6mpqa0qbpRDTGzEqs+411OQRCyCwUG5EVDA0rpTBFE6brdvp6UOvmgjHGKKUIWqHhkoCqmvhxywphjC4NDA8LRmsRtEJU1dQeB5CJREL1dnd+ZUeqDllWWGmtvYfzXyrQWrtWKKzsaPRIb/epwUQioUqDyY4duyq+/Mfnp9N3xh93nbwWUuofeTCRVigsIwur+1Y0rtt6oqNjkuJkRFGE2bFrV+XgZ+f3pCdu7/Rcp5hgPzQiUwdV0AoRiS48vLGh5bcdHX/MMGM0+//OIltLyzNrbk+Mb3ecfL3Rvs2Dx8QIKe9aVni4elH8bz1nTvzzXq7Zch/ueD5r6vofdEj4xhMiBAMAAAAASUVORK5CYIKJUE5HDQoaCgAAAA1JSERSAAAAMAAAADAIBgAAAFcC+YcAAArpSURBVHiczZptcFRVnsZ/5770SzovnaTTGMiXZWHGYXAQIisrSAtMFQZYtgg0s+rqVI01Tk3NyoIsjm65hMgCi8pkKSgz7MzWrA7jjobdUUyAWXwhZAVBBGTCikgUCzAh3XlpSNOdvvfcsx+abgMkGIEoT9X90N3nnH6ec/4v55z/hatDhEIhA8L6l7QbAoT19H8jrtZqwB/D4bBeV1cnM5+rXnnFdWjzjoCUSc8NZHkF9DxP8m8r740uXLgwNRCXvuhXQKbDI5s2mUd/99q8Cxdi4d5EotyyrVuUUq6B+t0AKCFEyjTMsy6P52Bubn7djHvu/O/q6urUQCKuIBImrNdRJ+++Z/bMWKxjbc+52Lhk4gKWlUIpBagh4v4FJSEEpmni8frIzcv/k78w8MTutxu2pU35UhGXCMio/IvJM56MdURXd3dFsW1bapqGEEJc3n4IoZRSynEcDMPQCwqLKSwuWb7vnTdXXr4SWUKZH+78y+8/0dnRtqYz2i41w0ATQk/P/DcAIUApR9q2KiwO6kXFwar97771dF8Roi/5KffMmRFpO/VGtL3V1g1TB/V1zfjVIYSSliUDwVuMkmFlFf/buG1HhnPWLMJVVeaxV7d/0N525lallAS+gdB5VUhAC94yoqV8/KzbXnihuhdAC4VCOqBO79o3N95z/lbbtiWIm408IHQppXMh3jPqo0/3VgIqFArpWmMwqAAS587dn0xcUJqmqaGPNNcChaZpKpGIq8T5nvsAGhsblUZdnayqesWVTCXKbSslhBDaN011IAghdNuyRG/vhQlVVb/xAFIDOHCgvkTadtBJR5ubw3EHgFIK27ZL3ntv5zAAI/217U5n2K/XdIQQlzyXw3EcHMfp2wNQoDAT0vJAVsDQkOuLTC7RNA1N01BKYVkWvb0pLCuFlJK++UbTNDweLz5fDlL2uw0ChkCArqcDmGVZ2Lad/hPDwDRNpJTE43GSySSaplNUVMioUaMYPXoUI0f+GcOGDcPr9ZJIJDhxooWmpiaOHv0/cnNzh15Axgy6u2OAIhAoprCwCICurk6i0Q5ycnKYMGE8U6fezbRp05g4sfwSclJKent7cblcGEaa2rPPrmPlytX4fDk4zpUmfkMEaJpGKpUilUoxZ84s7r//PsrLxxMIBADo6OjkyJEjlJWVcdttYxFCcPr0GV5/vYH9+9/jww8/5PPPPycWO4dlWbhcLkpKAixbtpRly5aya9duGhsbyc/P5xKXuBECNE0jmUzi9/tZv76GuXPnXNGmrGwEZWUjAIhEotx33wPs2bMXx3FQSmGaJqZpous6Qghs2+bQoQ9YvfpfmD+/ktGj/5ydO9/o19GvS4AQglQqRUFBAa+//ipjx34363Ca9kU6UUpln0CgmDVrVhEO/w2JRCLrGxkHVkrhdrsQAh566EF0Xef99w/i8bhxlHMFh2tOWkIIDMMgmUxSW7uRsWO/i2VZ6LqencnMo2kauq5jGAaO4zBx4h3U1m4kHo8jpcyuRGY12tsjTJ06lcceW0x9fQMHDhwkNzcXR17pA9ckIBNpzpz5jHnz/pqKinuxbRvTNAfV17ZtKiruZfbsWcRisex4pmkSjUb53vduY8uW33P69BkWLVqC1+u9LB9co4DMrMdi57BtyfLlK3j++Y04jpMlMciRUErx4IMPoJTKrtDZs2e5++4p7Ny5A6UU8+cvJBKJ4PG4GehMMmgBmeQTiUSYMmUy77zTSHV1FXl5eVw8sQ2avq6nx7r99nEMH15KPB6ns7OLn/zkEXbu3EF3d4yZM2fR3HyU/Pz8qyayQQnI2HoqlWLVqpX88Y8N5Ob6WLz4MXp6egAGnKHLoZRCSommaZSVlZFKWfh8PjZv/g82blzPG2+8xbRp3+fYsY/w+wuyyfCaBaRNJkYwGKS+/jWWLVvKiy9uZvz4iWzdWo/L5Ro0cduWWTM8fPgDKivDTJt2D83Nh1mwYD5PP/3PVFYuoLu7m7y8vC8lD18SRg3DoKuriwkTxrNlyysMGxbk4YcfYfPm3+Hz+QDo6Ohg+PDhA46RiTDpKKRz8uRnrFv3C5qbj7Jkyd8zd+5fcfjwByxePJ89e/ZSVFSEEOKqZjMoAbquE4vFmDjxDhoatpJIJAiFpvPuu/soKSkBoLW1lYMHD1NaWoqUDoaRdmSlFI7jZDduACdOtPDLX27iwIH3+cEPFrJhw3osy+Lxx5/kV7/6d2zboqSkBNu2B22OAwrQNI1EIsGIESPYsuVlenrizJxZwfHjJwgGg9l4L4Tgt7/dzJw5swCVnbVMLgDYs2cvL7zwIi0tLcybN4/nnnsGgJqa9dTWbuLkyc8oLPTj9XoGZTKDEJCOJqlUiuef30BRURGh0HSOH/+Y4uJiLMsC0huvgoICGhq2sX37Dioq7s2O0NZ2lq1bt7Jt23YAHnjgfjZtqgVg7dpn2bv3XaLRDlpbWwkGS7Asa9Am86UCdF3j/PnzTJo0iRkzprNq1Rr27dtPaWkpvb29V2TYnJwcfvazRfz615uIRCI0NGyjtbWVcePGsXr1KsaM+Q7RaJSnnlpOU1MTs2fPYvHiRSxdugy3231Ns35VAUIIent7KS+fgJSSl176PQCJRCKb7qWUWJaFZVnZneiTTz7F5Ml38cMfPsSMGdMB2L27iYcf/jHt7e3Mnj2brVtf5ciRP/GjH/2Ytra29PZggAx7zQKUUrhcLo4dO4au66xY8U+sW/evRCIRUqkULpdJQUEBZWVljBkzhjvvnMjkyXcRDAYB+OSTT1izZi319Q0MH15KZeU8Jk2axKlTp/jpT/+OP/zhVbxeL3l5uUh5feT7FSClJC8vj8bG3TzzzHM8/vg/EA4vyB4BL4/7nZ1d7N+/nzfffJvdu3fz0UfHicfjFzO0Tm3tv/Hzn/8jbW1tGIaB3++/uIrXT75fAZCO3R6PhxUrVvLyy3VMmXIXI0eOzB732tra+PTTk5w40cKpU6eypzCPx4PX68Xn8yGl5MiRIygFbrcre7i5Vmf9SgIy8PsLaGlpobm5+RJbzWRT03ThdrsoLk4nn8wtQsYxvV5vts+NJj4oAVJKvF4vOTk5/d4y9HXq/vB13GpfFGD0CiEsEO7LG1xvlLixUIAAge3VzSRc3MzdcceciK4b7Vp6lm/Gi9EshBDohhH59rfL2wE0wmG9unphyu32HDRMUynVz8HzJoFSShqGqTxu76GamqUJQNdC7e0CIDcv/yWP1yccxxE35/WowHEc4c3JET5fwX8ChEIhoTU2NkpATBj3rddycvOOG7qhgRqakHFdUI6u65rXl//JiNLv/BcgGhsbpQaocDisbdiwobewKPiovyggpG0rhLh5fEEIZdu29BcFRFFRYFFdXU0iHA5rgNIA6urqZDgc1pverv8ff2FgeWFx0JCW5QAOX+GsOwTEARxpWbKouMT0+wMrm3Zta7iiyJdBtsx61/Tl3Z3R6u7OKFLKy8qsQy1IwRdlVqXruuEvDOAvDqzcv+et5QOWWftAB+SUUMWcWHfX2nhPbEziQhzbtr7WQrdhmHhzcvDlFhzzFxY/0bRr22sZbpe27gcZlY8+ut79/uHtCxLx8+Fk8kK5ZdtBlOMawjcNQGgp0zDb3R7PIV9uwZbh5bfW1dXUJPqr0g8ooK+IzOclS9Z5P/74cImUKU/ScYZEgUfTlJ7rSo6edHukZunSxEBcvgouvm7zjdSMB/W6zf8D7goeINXaeQkAAAAASUVORK5CYIKJUE5HDQoaCgAAAA1JSERSAAAAQAAAAEAIBgAAAKppcd4AAA98SURBVHic3Zt7dFTVvcc/e59zZpKZyXMSEAy1gICA60IF5GUJqKEBIhbtSKkCeosgV6+rLWtVkasxVYFVRVEXV0Rcio/eQgoV9PIWEnkEqAXkEQyVAlcQIWFIwsxkHudx/5g5U9AACU/hu9asNXPO7H327/v77d/+/fbZP0HzIaBY5OeXSftCIBAQ59HPBcPj8Vj29/KBA01KSizAOkuTC4LMz89XL1XnFwuJMcpz/jGBpmhO+Hw+WVpaagAIIRg8+BedInr4plhUb2MKw43VpH4uCaRUAooiD6e4nHtWfLywSghhAfh8PqW0tNTkHBZx9oEXF0tKSkyAggJf21C4fmw43DAi3BDqohu6ahg6lmleLFnOC0JIFFVBVTTDmZq6JyXV/ZGWos0rX/nxV3ERimVJQoZG25/pRoJBo6CgwB0My6eDgfr/CAbq04KBemKxGJZlGoDVNCO6lLAAhBBS0TQNlzsNtycj5ElLf0N3iz9sWb683palsdaNjt5u0H/QsG7RhtAHtSdqbq7112Cahi6lIkUC1iVzN82DEGAlYJqmKaVQM7JyyMrK+VJLSR29sXzZ5/n5+Wp5ebn+vbbfvWALP2DAsJ+eDNV9Uv3t4fRQKBhTVVVFCMEPReozIcGGrut6aqpLa9EqL+j2eO5eX7b808Ys4XRvWVwsS0tLjfyCYTefDNV/cuTwwfRwOGRomqYBP3zhgcQYhaZpWiQSNo4cOuAOBAJLfnp70S2lpaVGcXHxaTKf+kMUA0VF413BumBp9beH0vVY1FAUVbGuBsG/A8uyUBRF0XXdqD5yyNUQOLlg+PB/T0vcTlp+kgCfzydLSkrMmtr9z9TVHb8pFAroV6vwNmwSwg0hvfbE8fbH/F8/V1JSYvp8vqTcNhMSMO+80/ejYzWHvjxy+IBTCCG48i7+IkFYpmlYrfN+rHuvu67L2uUf7YNiCSWmBMjPz5cAwUj9r0PB+lTTNEziBFwrEJZlmsFAvSN8MjQewA7lbSGFz+eTX+3/Zse3h7/urOsxSwjR5HDyqoBlmVJR5XXX/+irW3t07TJnzhwdQMZNAcsfkO2j4UinWCwqrjnhAYSUuh61opFw+6r91Z0Aq7i4WEjbFMKRQFfdiCmWZRpcU9afQDw8MA1dF0Y0ejNAWVmZTGraisbyDN2AS5hOXlHEwwNL12OYZrQNxNN4aefylsBtWSZxqq7gQC8Z4kJZloVh4rav/uDzextCCIQQSBlfnS3L4tQYxb5vmiZmMzLUHywBcWElQggMwyAajRGNRhKZKEgpUVUluVrruo5hmDgcGh6PB4CmBHGXnQApJVLK0zR4qvakFJimRSQSIRwOYxgGLpeLli1b0rZtWzp0aE/btm1p3boV2dnZOJ1ODMPA7/dTVfUPNmzYwIYNG5FS4nQ6z2kNl40ARVEwTZNAIEAkEkVRJPEcC2KxWFJ7sZiOpqm0aZNH9+7d6devD71796Zr1y643e5zPCWOVatW8+ij/0lNzXEcDsdZLeGSE2Cbcl1dHZqm0bv3rQwY8FNuvrkrubm5AFRXV7N7dyWbNm3mpps6MWRIIX379sXtdiX7CYVCbNu2naqqKvbt+yeHDh3G7/fT0NCApml4vV66dfs3fL57KSi4k9mz32DEiHsTGfwVIsB+uN9/gqFDC5k06bf079+v0f/ec8+I0377/X62bt3Kxo0VVFRsoqpqL0ePHiUUCiWmikz6CMsCyzKZOzfCO+/MY+nSJQwalE/nzp3Zs2cPLpfrjFPhkhFgOy9d15k5cwaPPDIeSCxDhvG9VCORuaHrOlJKysvXMWrU/ei6QUqKE4fDgcPhICUlpVGtxrsT7Nu3j5MnA7Ro0QKn8+zmD83YPm4O7AHGYjrvv/8ujzwyHsMwkoKrqoqiKKd97A0nTdMQQjBixN385S8LyMzMID09HafTmSQv7vGN0z4g8PtPkJ8/gHbt2vLNN0fYv/9Ast1lJUBR4nP+xRenU1Q0jFgslhS0KZBSous6RUVDmTr1efx+/1mTUyklsVgMj8fNs88+gxCCDz/8E99+e/ScTvCiE+BwOKitrWPo0CE8/PCv0XU96e2bA1VV0XWd8ePHMWRIIXV1dY0SaC+p9fUnee21mXTv3o19+/bx6quvk5GRnrCOM+OiEWCbdm1tLUIIpkx5EsuyLmhbwW47efITqKr6PU1KKTFNk9raOl599WVGjRpJKBTi4Ycfoba2Fk3TLo8PsLVVU1NDnz69WbFiKT169Eg6tvOFoihYlkWvXj3p1asngUAAmcjfVFUlHA4TjUZ5663ZTJjwMLquM27cBDZurCAjI+Oc2ocLJMDWut/vx+12M3Pmy6xatZz+/fthWVZysBcC23EOHJhPJBJBURQ0TcXvP0FOjpeFCxcwevT9NDQ0MGbMQyxcuAiv14uuf+8VQKM47xHakV1NzXGGD7+LNWtWMXHiBCKRKNXV1ecMQJqO+HLatWsXHA4Hpmly7Fg1BQV3sHr1Cm6/fRCHD3/Dz39+LwsXLiInJ6fJwsN5EqCqKsFgEICZM2cwf/6faN++HRUVm8jPH8SOHbsAmpWVNQbTNLEsE0VRaN26NcFgANM0mTbtBZYs+Ss33HADn322jsGDC1m3bkOzhYfzCIRsk+/SpTNvvvkGPXv2IBaLMXXqdF57bRZ1dbW4XKnN7fY0xAWP+w8pJYsXL2Hy5CkUFv6M6dOn0q1bNwBeeullpk6djmlaZGVlNlt4aCYBqqpSXV1DUdFQ3nprNl6vly+/rOKxxx6nvHwdLVrkEomkcPTo0WYPBE4XHGD79u089dR/UVm5hyee+D0TJ04AYPfu3Tz55BRWrFhFVlZmMm44HzR5CsSFr+bBB0ezYMH/4PV6+fjj/2Xw4CFUVGyiZcsWAESjUXbvrgSalo9DXHDDMJBSoigKVVV7GT16LMOGDadjx45s3fo3Jk6cQDQa5aWXXqagYAhr1qwlNzcnmUafL5pEgKqq1NTU8OCDY5gzZzaqqjJ79puMGvUAwWCQzMxMYrEYpmnidDopKysHzr4E2mGtvVooisLOnbsYO/Yhbr+9ACklZWVrmDnzZbKzs1m6dBl33DGYp556Gl3XycjIQNf1C3a05yRAURRqa2spKLiTWbNeB2DGjFd4/PHf4vG4cTgcSfMzTROPx8OWLX9jy5bPkwnRd4W2lzZFie/orF1bxogRv2DIkCKEEKxcuYx5896hQ4cb2bx5MyNH/or77hvFF1/sIDc3Byllk9b4puCsPkAIQSQS5brrWjJ79n+jaRpz577N5MlTyMnJaXT/TQiBrutMn/5HFi0qTQptk2lbhd/vZ/78UubNe49jx6q5++67mDHjRdq1awvA9u1f8MIL0/j887/j9/vxeDzJvi8mzmoBiqIQCJxk0qTfkZd3PRUVm5g06fdkZWUlHdZ3YRgGGRkZLF26jDlz5p6W+em6zqpVqxkz5iF69uzNu+++xwMP/Irt2//OK6/MoF27tmzevAWf75cUFg6lY8cOjB07GlWN6+lCl9XGcEYLiGs/Ql5eHiNH+jAMg2ef/QO6ridD3zPBsiyys7OZMuVpcnNzychIZ/78BaxfvxFd1xk0KJ8PPniPfv36JtssXryEWbPeYPfuSoqKhrFr1xdUVe3lnnt8FyWiPBPOSkA4HOEnP2mH1+ulsrKSiopNSe2f6uDspMU2dztGj0ajjB49lnbt2nLLLbcwffoLDBlSmNTowYMHef/9D/nznxfQ0NDA/fePYuHCBaSlpfH22+/wm9/8DqfTiaZpl0T7ZyUAQEpBONwAQFZWdmJJ2obDoSW1YlnWKeu3isfjpk2bNnTp0pm+fftw22396dHjlmSfgUCA1avXsGjRIrZu3Ub79u2ZNu157rqrCIDNm7fw/PPTWLlyJZmZmRe8zJ0LZyTANE1cLhc7d+6ivPwz8vMHsHz5Jyxa9BE7duzk+PHjxGIxXC4XXq+XvLzrad++HZ06daJDhxuTWgaoqalh3br1rFixivXrN7B37146duzAY489yq239sLvP8Fzz73A6tWfsm3bdgzDwOv1ntHPXBYCbEgpGTduAq+//iqFhYMZP37cOTv1+/3s3LmLzZu3UFGxiR07dnLkyJEkqTk5OdTW1lFcXEIwGCQajQLgdKbgdrsu6jJ3LpyVAMuycDqdHD9+nJEjR9GnT2/69etLhw4dyM7OQlEUwuEwfv8JDh/+hgMH9vPVV//k4MGDVFdXEw5H0DSV1NRUMjMzgX9FfbquI4QgLS3te6+1Lpfw0AQLME0Th8OBEIKNGytYu7YcKUXCCQosy8Qw4lmblPGXHU6nE7fbTVpaWtJHfFco23FeyvndFDQpGbJfY3k8HtLTZXJenrrlZef/9qe5LymvFJqVDV4tQjUHMnnmXohQXJvX5OEA7ONQQggUQci+mgyxNEU5pMSXLnGtHI47DYljIKqqIhXta4gXXMjy8oEmgNBSKlVFNYWQylVxJLa5sBJHylXNcqSm7gYYOHCgKaHEBESLjF/+Q0tJ3atpmmXFz8pcYzBNVdWEw+Hc702TXwKUlJRY9kFJpbT0PiPVmbrQ5U4XpmmY18whUSC+s2yaLncaKS73X0tLS6OJ0po4AeXl5SaAw+Oa6/akRaSUkmtrHlhCCOn2ZMTcTvccAHvq207Q9Pl8SvmKxQdcbs+szKwcaei6cS2clhVCYOgxIzPLK90ez1uffvrRXp/PpySm/ml2LoqLi0VZZaUrePDotiOH/+/GSKThqj0uD4AQmIZhOBxOpVXeDQc9rbK6l3fvXn9qed2pOw0WQHlpacCVlnlfbqu8kKpqimEYV6UliITwiqIoLVrlRVJdnpHlixfXFsdvJzV6xpKZ2wYW3hEMBBYfO3LIHW4IxRRVVRP1KJdPivOCACzL0HXDmZKqtmiVF3a70+/Z8NmyZY2VzDSqWrvAaMCAol4NkcD7J/w1nWpP1GBZli6llEJIGS/NgStPiCA5Fss0DdM0hRBqRpaXrOycfaku95h1a5dubHLRlA2brTvv9GWEovXPBurrJwQDdanBQD26HsOyLAPElZY+AUsIhKImyuY8aRkRT3r6XDOFZzatXOlvdtmcjVOLDgf9bHinSCjyUEND8O5IuOEmQ9cxDP2KJ0fxwkkVVVVxOlP2pro9S1JU5ztr1iyphH8p8oztm/KMU0tni4uL1Q1bKjtHGhq6mEa0jWHhtizrinhJSbx0VmjKIU117Onw48LKOXMmxKDppbPNet7VUzxd3OR99PPRXDxeKIsXWlyp0nkbdjo/cOBAs+Q8yuf/H34BhA4w91UHAAAAAElFTkSuQmCCiVBORw0KGgoAAAANSUhEUgAAAIAAAACACAYAAADDPmHLAAAi7klEQVR4nO19eXhU1fn/55x77+yZ7AFkRxAIUghLEhJkggoqiuIyLq2Afq1aq9a6tNY1RovWVr+2tv7qLotY24BaFqGCwKCWSEACfg1bICRAgOzLzCQz995zfn/cuZcEAiRmEhKYz/PwPMzMnXvPnPdz3vc973nfN0AEEURw/oKc58/vLuBn68FdJQACZBOXawMFgKSkJJ6bm8twFn94NwNxu920vLycAIDHk8WAHI4umJ9OJYDb7RbKy8uJx+NRTnEJHTjQZerMMXR3lJR4ggBYa5+5XC6xsxdLZxCAuN1umpubqzZ/LyVtygiJCmMJFcYS4CIC2oeDxwKwdcIYehIaQVALjjJw7OVQtzPCt+V/s34XAGMOXS6X6PF4VISZCGElgNvtFpoLfsKkqRmiIN5AQKZzzpMppYKqqlCUIBRZhqoqUFX1dLc850GpAFEUIYoSREmCIIjgnHGA7GKcrVVVZemWvA0bERL8iXPcUYSJANlUt1njx4+3CaaYWwUq3EMoSWOMwe9vgM/bgECjX5XlIGdMJZxzcB5xAgGAEHACAioIXJRMxGKxCnaHEza7A5QK4Jx9xxh/t0qpX1y0eXM9ACA7myInp1XT0a5nd/QGIdWkAMDE9Ky5oig9QQVheKPPh9raKu731quKIlNwkBAAEnosIec9AzgAcG684pyDM85BwAVRYja7Q4iJSSA2uwOMsWJVUV7enLfuHQCs+dz/WHRk/g1bn5I2+SdmyfIXUZCyfN56VFUeUxv9XsI5p4RQEEJACAHnEae/LdDmCuCcgXMGgDCrzc7iEnqJUVHRUFRlk9zY9OutW7/a3Fz7/qhn/cgxUoQ814npUx+UJOllRVGtFccOqd76OsIBSimNCD0cIATgHIwxAGB2h5Ml9e4rSpJJlpXgs/mb1v8hdKUhk/aAtn9E2RQAGzp0qHlixqULzBbr6/V1tdaS/bvUhrpagVBKKRUAICL8cCA0h5QKoJRSn7dOLN2/R62rqRLNZutLqZMuXZKcnOwAwLKzs9stz3ZqgGwK5LChqanOBNH5b0GSso6VlSq1NZUCIZRQSiNC72QQQsA4A1cZd8bEqX36DhQVVckP+JquLij4uqK9u4T2EIACYKmpqU4iRq0SBDHj8MH9srehXhIEEZGgXleDQFUV2OwOud+ACyXOWUGTr2l6QcHXFWiHOWiryiBut5skJyebiBi1TBDFjIMlRbKvoV4SxYjwzw44RFFEo88rHTywVyGEjjXbzKuSk10OIBto4+JuEwFcLpeQm5ur2p2935Ukk+tw6X650eeVBFGMqPyzCM45BFFEU6NfPFS6TxZFaXxUtPAhkMNcLpeANpDgjARwu92Cx+NRxqe6HjBbLLOPlpVqaj8i/G4BnQSNPq905PABWTJbrhuflvWUx+NR3G73GeV72guys7ND+/wpI00m8yu11ZVqbU2lqIUrI8LvLuCcg4oi6mtrxOrKY4rZZH5+woQpE3Nzc1W32y2c7runJUBhYSEBQCQqvsNU1VxxrAyEUBKx+d0QnIMKAqksP0LkYIBSk/Tu+PHjpeTkZI7TmIJTEsDlcom5ubnqxPSsn5pM5szyo4cUVZEFQn9E6CCCrgEhYEwVyo8eVkyS6SfEFHVPTo7hD7T+ldO9n56ebuHU8UMw0DjoUMk+TmhE+t0ehICpKrug3yBis0eVy018+Nata+tDn56kulsVaIgxXOXmW0RJGlxVeYxxgEYyuHoAtCNWWl1VrgqC0EuQ2J0A+Km0wGk1QGrGZVuUYDDl4IG9jOjx3Qh6AAgYU1i/ARcSs8W2VwnUXLx161b91LCFFjhJA4S8Rj4+LStVFMRxtTWVnHMuGEe4EXR/EAAgtLamiguieBFEexYA3tq28KQ39MRESuktjDH4fQ2MUNrszDqCbg/OQQhFo9/LVEXmomC69VSXnrisQ6/dND2zdoff700uO7ifUSpEnL+eBkLAFIX17juQOhzOg5Xl4rCiotUBaDI2VvMJgs0mAPiECZVDAQz3e+sRyuTpyqFHEC4QUJ+3nhOB9o+NbRwNACeagRYv9Lx9ImI8pVRoavSrhBASifr1QITMQKCpUSUAOCWpwHETr6NV1U4FMlZVFchykINEtH9PBSEEiiJDURQIkjimtWtaSDcpKYkDAAEdpsgymKpGtH8PB2OMyMEACMcwQK86Oo4WBAhVoAAgfRVFjhz49HRoOZlElmUA6AOAADkMzZz/5gTQvUMKIEZVFXCARPb/PRe65FRVASfE2a9fuuXEa04y8KFaPatesRMRf48HYaoKAm6NjRXPTIAIzi9ECHCeI0KA8xzi2R7A+QK9PE7fV596f81DZWHc+NeZiBAgzGguaL00TlVVyLIWkFEUrSS+deFq3xEECkmSYDaboaXdo9PK6CME6CAIITheB8kgywoCgSCCwSAYY5AkEXa7HYmJCUhISEBSUhISEhIQGxsDh8MBq9Vq3Mvv96OmpgZlZUdQUlKKkpISVFdXQxAEREVFaVVBrMMV4S0QIUA7oa9sSikYYwgGZTQ1NUGWZUiSiISEBIwYMRwjR47EqFHJGDFiOAYNGohevXohJiamzc9RFAUHDpRg06ZN+Oyz5Vi3bh0URYHTGQVFCZ82OK8IcHy1AidHODTbyxg7STU3/54sK2hsbEQgEITJZEKfPr2QnJyMtLRUjB8/HhdfPAp9+17Q6vN1c6A/Q3tM82dpcTdKNRMwdOiFGDr0QsyefTs2bcrD008/i//+dxNiY2PDZhLOeQJQSkEphaqqCAQCCAaDUBRVr7sPXaWdnImiAJPJBLPZDEEQDCIEg0H4/X6oKkN8fCwmTUpHZmYGJk/OxJgxP0FCQkKLZ3LOIctaKF2z6QIEQQAhxLDpbYGiKGCMQRBETJqUjtWrV+K++x7A4sUfhY0E5ywBBEEAYwxerxfBYBB2ux0DBvTH4MGDMXDgACQlJcHhcAAAvF4vysvLUVJSiv37i3Ho0CH4fD5D3V9wwQW48sorcPnll2Ly5MkYOvTCFs/S+h4pIIRAkiQQQmAytWx+5vc3orKyEhUVFTh27BgqK6tQX18Pn88HWZZhMpngdDqRlJSI/v3748ILhyAuLg6AppVUVYUkSXj77b+jpKQEeXnfwuFwdNgnOOcIoAu+pqYGZrMZaWmpuPrqGXC5pmD48Itgt9tP+32fz4fdu/dg/foN2LNnL6ZPn4YpUyYjMTHRuIYxBlmWDYHrK1xHWVkZ9uzZix9+KMTOnbuwb98+lJWVoaqqGj6fD4FAILQTAE40AYJAYTabkZiYiHHjUnDXXXdi+vRp4JxDURSIoogXXsjB9OkzwjJf5IT/84EDXZY+/Ux762qr+pUfPcxEUaQ94VRQV7V1dXWQJAnXXXct7r77LmRmZrS47rj9PdnO67a+Nejf0z1+HZxz7Nu3H/n5W5CX9y127NiB/fuLUV1djUAgCEo1tS9JEkRRgiDQ0/gh2v0YY1AUzdeQZRmPPfYo5s173jApjHFcckkWfvjhB9hstlNqAS0fQOEJib1JbEJija+u6cLvv/+6Bs3Sws4JDaB75JWVlZg6NQvZ2c9g0qR043NFUUHp6QWsQycHY8wQtO5HAIAsy6ipqUF+/hasX+/Bt99uRlFREWpqasA5YDZrPoTD4YDTSU8K6OiO4JkgiiJiYqLBGMdrr/0ZN9wwCxMmjA/tNiRcdNEwbNu27Ywa7YzP6dC3uwEEQUBTUwCcM7z44u/xyCO/BiEEqqoaAhfFtpc0nEoT6ITYvDkft912O44cORJa1SIsFgvi4uJACMDYcQJ1xD5rKl+FKAqglOLo0WPG+5xzmM3msEQJe/RZgCAI8Pl8iI524pNPluDRRx8GoDllgiCccbW3B3r7m4yMSXjvvbcxYMAAWK1WOJ1Og3CKora6jewIFEWFw+HAiBHDAcDYTVRUVLTwO34seiwBdOFfcEEfrFy5DFOnugxPPBwT0xp0EkybdjmWLfsUiYkJaGho6LTnCYIAr9eLSZPSMXTohQaxGxq82LVrN8xmc4d3AT2SAJRSBAIBxMbG4pNPliA5eaThIXfFsxVFwahRyfjkkyWIiYlBIBAIq7Y5EY888msAMM4QvvnmGxw4cAAWi6XD2qbHEaD5AcuiRfMxcuSILhO+DlEUoSgKkpNHYuHCD6AoiuGhhwuSJKGyshJz587GlCmXGKufEIIFCxaG7Tk9jgCCIKC6ugbPPfcsLrlkMmS5a4WvQyeByzUF2dnPoLq6JmymQFPzDRg5ciTmzfu94VcIgoBvvtmElStXITo6OiyRwB5FAH2fP3VqFh566EGoqtouD78zxqOqKn79618hK2sK6urqO0wCSimCwSAsFgsWLHgfsbExhnZRFAVPPvl0WMs0exQBOOeQJAkvvvhCGxIrOh/N4wTz5r0AURQ65JQdP7MIYsGC9zF27BjD7guCgJdeehmbNuXB6YwK27FwjyGA2WxCTU0NZs26DuPHjzNs4tmGrgUmTpyAWbOuRV1d3Y8alxbMUuH3+/Huu2/iyiuvMHwLURSxevV/8PLLf0J8fBwUpUMNwls+N2x36iRQSiEIAiorq2G1WvHAA7/slgUrnHPcd98vIElSu8cnCAIURYHf34h3330Lt9xys7GlFUURu3btwt133wuL5aSs7g6j2xKAEM3RamxsRF1dHa666gqsW7cG48ePA4Busfp16GNJTZ2IiRMnwuv1tnlbqP9GAPjoo0W49dZbWsQzDh48BLf7VtTXN8BkMoU9I6hbEkA7iwcqKipx4YVDsHjxQixd+i+kpIwN+3YrXNBDzzNnXt3muIAkSairq0NCQjyWL/8MM2deA0VRDeEfO1aOG290o7j4ABwOR6fkBXYrAugqr76+Hqqq4oknHofHsw6zZl1nxNa7o/ABGAJ3uaacUVj67ywvL8fYsWPwxRerkJ6eFrLtPLTyD2LmzOvwww+FiI6ODqvdbzHuTrnrj4B+jl9ZWYnJkydjzZrVyMl5Fg6HA7Ks/fju3KVOJ+aIEcPRr18/BALBVsmqZxqVl5djzpzZWL16JQYPHmwQRhRF7Ny5CzNmXIvCwp2IiYnpNOED3YAA+mqoq6uDKIp45ZU/YvXqFUhJGWukUUuS2K2FDxyPUFqtVgwZMhjB4MlmQBRFeL1eqKqK1157Fe+++1YLbSGKIjyejbjqqmtQUlLSqStfx1mdVf1wpaKiEi7XFHz55Rd48MH7jewX7ShXxJEjR7Bu3XoA3fuvkOgO2oABA0I+gfa+nk9QUVGBESOGY+XKZXjggV8aqV76TmfBgkW44QY36uvr4XA4Ol34wFkkgCiK8Pv9kGUZ8+Y9j5UrlxlxfS3Cp636f/0rFxMmpGLNmi8BdF6BRDigC7RXryQwprXoFUURTU1NqK9vwP3334d169YiLS21WcKnFkd47LHHce+990EQRJjN5i77nV0eRNc93KqqKowcOQJ/+9vryMzMMA549NVSXHwATz75NFasWAmfz4d+/fp29VDbheY5CCaTyUj9Ki8vx0UXDcMf/vAirr56hnGtPg8lJaX45S8fwBdfrEFiYmKHE0naiy7VALpNLC+vwG233YL169ciMzMjtOqZMYEffLAAWVmX4bPP/o3Y2FhIkqlL1OGPgS4wQRAQDAbxyiv/i7feesfwa37xi3vh8azH1VfPMJJG9CTSzz77N7KyLsOGDR706pVkhH27El2mAQRBQCAQgCzLeOml3+Oxxx4B0HI1HDlyBI8++lssXfoJoqKiEBcXF5oUBp/P11VDbRP0tC89CPT556vw4osvIy8vDwCQlpaK559/DpdddikANIvsCfD5/Hj22efw5ptvwWKxICYmxtjpdDW6hACiKKKhoQExMTF4++03ceWV00/Ksl2xYiUeeeQxlJYeQkJCgpFrL4oCCKEoL6/oiqGeEc0FLwgCduz4Hn/606v47LN/w+ttwKBBg/Hgg/fj/vvvM2y5Hs8HgK+//gaPPvpbFBQUGHn/Z1O7dToBJElEdXUthg0bio8+WoRRo5JbhDoZY3jmmWz8+c9/hckknXTYwTkgigJKSkoAnL0Q8ImCP3ToEF5//Q0sWvQhjh4tQ3R0HO6+++f43e8ex5AhgwGgRTzf7/fjxRdfxt/+9v/AOUNCQkK3MGudSgA9qyU9PQ0ff7wYvXv3Nn60rvLvvfeX+Pzz1UhM1MqrTpwUxhhMJhP27y9GU1OTkQbVVRHBEwVfVVWNt956G++/Px/79hXBbLbgqqtm4De/eRRTp2a1+A36ql+zZi2eeupZFBRsR1xcrHG23x3QaQTQhX/ppVPxj38sRnS0s0XAY8uWrZgz504UFxejd+9eCLUyOwl6CvTBgwexe/dujBkzpksIcKLg6+rq8MEHC/Duu++jsLAQlFKkpaXjoYcewG23ab2YT1T3R44cwfPPz8OHHy4GpRSJiQnGEW93QacQQBRFQ/hLl/4LVqu1hfCXLVuBu+++F4FAAHFxcacUvg49O3bDho0YM2YMGGOdFhlsnn6lb1cXLvwQCxYsxI4d/weAY/To0fjFL+7B3LlzYLNZjRx+QaChfT3De++9jz/+8RUcOnQIsbGxAM6urT8Vwk4AURRRW1trqH1d+Lotf+ed9/Dww4/CarXCZrO1aVIYYzCbzVixYiV+9asHOsUPaF5IAgCHDx/GwoUf4qOP/oEffigE58CoUcm46647cccdcxEbGwMAoRpBCknSpvKLL9bgpZdexn//mweHw474+PhuKXgdYSUApRQ+nw+DBg3Cxx9/BKfT2UItvvbaX/C73z2J2NhYo5iiLWCMweFwYPPmfOTnb8HEiRPCkhGkq3k9FAsAO3fuwsKFi7BkyVIUFRWBEAGjR4/G3LmzMXfubMTHxwPQ+gQQopk6ANi+fQf++MdXsGzZcgBAQkK8sZPpzggbAXSBiqKIRYs+QO/evVo4Q3/+8+t4/PEnER8fZ0x8e+8fDAbx97+/hdTUiR0a64lqHgA8no1YuHARVq/+AmVlByGKFqSlpWH27Nvxs5/dZnT3OC54beoOHDiAv/71DSxatNjY6gLdU923hrARQBAE1NTU4o03Xse4ceNabPXmz1+Ixx9/whD+j3GCVFVFdHQ0Pv30M9x//32YMGF8u7RA89Wuq/mamhosW7YCH3/8T3zzzX/R0FADm82JadOuwJw5s3HjjdcbPXyOl4NrU3b06FG8+ebbmD9/IUpKipGY2AtxceHN1+sKhIUAmvBrcM01M/Dzn/9Pi+je2rVf4sEHH0JsbGyH257pVTlPPfUMVq1aAQCn3RE01zTNV/vWrd8hN3cpVq5ciZ07d0FVA0hKugDXXjsTc+bcjmnTLjfu2bwPAKAJ/r33PsDChR9iz57dkCQTsrKmorj4AHw+X7c/tj4RYSGAqmoFjPPmvQAAhnotLS3FXXfdA5PJFJYOV7oWWL/eg7/85a94+OGHTqoKOpXQy8qOYNWq1fj008+waVMeqqvLQakZI0ZchFmzZuHWW2/G6NEXG/cJBmWjXRsAHDx4CPPnL8DixR9h9+7dEAQRKSkpyM5+Bnv3FiEn5/dwOOxdepATDnSYAKKoZezec89dGDFiuHGiBwAPP/wYysvLw6oaVVVFXFwsnnvueYwblwKXawpkWTae2VzodXV12LjxKyxfvgLr1q3H/v3F4FxGXFwSrrnmOrjdN+Hqq68yHDtVVQ0/xmTSBL979x7Mn78QublLsG/fXgiChNTUVNx55x24++67UFCwHXPm/A+s1o7X6Z0NdJgAjHFYLGbMnn27caRrMpmwdOknWL58pRH8CBf08wNRFDFnzp34/PPlGDUq2fi8trYWmzblYdWq/8Dj8WDXrt0IBv0wm+1ISRmLGTOuwvXXz8K4cSnGd/Q4hN7uBQDy8r7F/PkLsWLFShw+XApRNCMjIxN33nkHbr75JjidTuzcuQvXXjvLIF1PW/1ABwlAKUVjYyNGjBiOlJSx2g1DNXOvv/43WCwdL19uDXpcoKamFjfffBvefPMNlJdXYPXq/2DTpjwUFRUhEPCBUjOGDh2CKVOm4LrrZiIrKwsOh9ZRQ+/kRalgqPmmpiZ8/vkqfPjhR1i/fgNqaythtUbh8sunY+7cObjpphuM3PyCgu24+ebb4PP5YbPZunWiyunQIQIQQhAIBJCcnAxJkoz2Jdu2bcP27Ttgt3eeTVRVFU5nFCoqKjBr1o2or6+HojRBFC0YPHgwMjMzcMUV03HppVlISkoyvqe3bzOZTEYnr+LiA1iyZCmWLv0E27ZtRzDoQ1xcEm666RbcccdcXHXVFS2cuzVrvsTPf34PamvrYLf3XOEDYSAAY8w4yNGFvWvXHgQCgbASoGVLVo5gMAifzwdFUWA2WzB69MXIyMjAZZdNRWZmJpKSjnf10hNOJElssdrXr9+AJUuWYu3adSgtPQCAYPDgIbjmmhmYPft2TJw4AcDxNDRVVfHqq6/hxRf/AEEQerzwgQ4SQN+C+f1aZYu+dRowYIDRLkUUxXZlurTWbFlvyRoINEGWtSzhXr2SkJ6ehszMDFxyyWSkpIxt0TCpeW6h9k97v6BgO1au/BzLl6/E9u3b0dTkhcUShczMybjpphtxww3XY8CA/gDQIkr49dffICfnBWzc+FW7I5ndGR0mgCSZsHPnTu1mogjGGCZPzsBvf/soXn31NVBKYbFYWjhYLfftx9uja/33FCiKDFmWjXiCzWZDr169MHz4RUhJGYu0tDSkpIxBr169WoxHluVQg2bJEDwA7Nu3H6tWrcaKFSuxeXM+amq05JK+fQfissvccLtvxGWXXdqicbM2ToqNG7/CO++8h+XLV0BRVOMcvyd6/K2hQwRgjMFut+G777Zh27YCI5dfEATMm/cCpk27HPPnL8SWLVtx7NgxIyf+eEBI78ilBVqsVivi4mKQlJSE/v37Y9iwoRg5ciRGjhyBIUMGIzo6usXzm3foNJlMhnoHNKGvXfslVq/+DzZv3ozKyipIkoS4uFhMm3Y5rr32GsycORNOZ1SLe9bXN2DPnj3YsMGDzz9fha1bv0MwGER0dLQRiDqX0OFtIKUUsqzgiSeexqpVy0O7AK0vX1aWC1lZLni9PpSUlODw4cOorKxEfX0DgkGt2bLdbkd0tBPx8fFITExAfHx8qOXaydE9RVGhqsdbsjbf88uyjO+//x7r13uwbt16bNtWgKqqKoii1q5dX7lWqw19+vRBdXUNPvxwMRobG9HQ0IDKyiqUlpaiuLgYhw4dhs/nh8Viht1uh91uN2IE5xrC0ilUDwX/7Gc/xRtvvG50r2reP7c90AtDmkf0WmsDU1x8AFu3foevvvoK3367GXv27IXX64PJJMFmsxml2s1bt6mqioaGBqPwRCOapoW0nHxTKK1b6PIU7XCjyzqFqqqK2NhYLF78EYqKipCT8xxcrktaNEzWV9DxNun6II87fnpaeGukaWxsRElJKbZv3478/C3YsmUr9u4tQnV1NTjnsFgssFgsSEy0GgJvTV2Looj4+PiTNIxOkNN991xE2E4DtRBtHL77bhuuvXYWLrlkMmbOvAaZmRkYMmQIbDZrm07umpqaUFVVjbKyMuzfvx87d+5CYeFO7NmzF2VlZaivrzfSxCwWi5Ft07zH7unQ1lat5wvCmhCiKArsdjs459iwwYM1a9bC6XSib98L0K9fP/Turf3VDJvNZnzH72+E1+tFbW0tKiurUFlZierqatTX16OpqQmMackkumrW/QN9pUaE2TGEPSVMt5lOZxQI0bzmkpJSFBXta/bXMo5fr5sAfb+tb98sFgtsNluLWEBE4OFHp2UFqyoDoJHBbDbDarVA3/adiOadtNvbVTuCjqFLKoM0YZ4bgZNzDT0rfSWCsCNCgPMcEQKc5ziJACUlniBAGinV9uwRy93jwakgACCNlZWNgRM/bE4A7XQGYACvEwQBRD+qi6BHQpdcKADXcOTI1sYTr2mhAdxut/66TJJM3bYnXwRthJavwSXJBM5xFAAHsimaKfYWBCgvL9ckztQiUZJABSGy/Hs4KKVckkwA50UA4HJtaCHzVp1ABl4gCCJESSK8B5+Gne/QazIFSQJj6vbWrmlBAI8niwFAUCVbOWfMYrHR7tqbN4IzIPTn7M0WqwAAjPPNAJCUlNRCq5+gAXI4AFJgVfdwhiK7w0lAwHhkL9AzwcFsdifhjJcdI007ACA3N7eFSj/RBHCXyyXA41E42Bc2uwOCIDHOIgToceAcVBCY3RHFOWdfHsrLa3S73QJO2Nmf5APoKkJRlX9SKsDucFDOGRAxAz0I2nG51eagkmQiiqL+89RXnvL9bJKW8U1BMNB08cGSIkb1yFAE3R+EgKkK69t/CLFYbQeqyqWRRUWrg6FPT68BAMDlcglADuNMecPmcBCrTS/wiGiBngCuqjBbbMwRFU0YZ28XFa0OaDI92Zk7jQYAkpNddmestLOx0d/3cOl+Tnta8fv5iNDq79N3EOwOZ40aZMPz87+sDn16EgFOJVDucrmEwkKPV1XlnKioaGJ3OBljasQX6M4gBExVYbU5WHRMHFVU5eX8/C+rTrX6gdPrdJKdnU0KCwtJ6aHqbxln40uL96ic84gv0L3B+g8aRkVJ3H1UVMbekZUVzMnJ4TgFAU6n0nlhYSHJzc1VVVm+W5QkNT6xD5iq8ogW6IbQVj+PS+jFLBYrWDB4T4nH01RYWGjUALSG09r03Nxc1e12C1u2bNymBINPxSUkCc6YOEUNFXxE0D1ACAFTFDicMUpCUh8x0NT0h/z8rza6XC4xNzf3tImVbZEicblcgsfjUVInTf1EkszXlx7YKzf6vZIgiOdMkWRPhValrMBisSkDBl8kKoq8dvOmddPdbjcNRf1OK6C2LmMCZJOf/ORTqzUqcQMlwoSDB/YqTY1+URAjJDhb0IVvMluUAYOGiQDfWa/6Jhfm5enlX2c8yWvrto4DOdixY4cv4AvM4JwV9B80TLTaHbKiKJGdwdkAIVCV0MofNEwEyB4lELyiMC+vGshuk/CB9uUEsuzsbFpQ8HVFk69pOuPqlgGDhknRMXEyUxSujSlChE5HaI5DNl8eMPgiESCFDYGmy7ds+eqgFu/PafMZfrsllp2dTXNyctjw4RlRMfHWBZLJfH115TFeWX6EMcaESKyoM0HAmApKCItL7I2EpD5UlgNf1AXrf7orP7/K7XYLZ3L6Tr7jj0I21Vk2cdLUp0VRylGCQVp+9LDi89ULACGUUo2tEf+gg9B2cZwxcHButTnUpN79RLPFAlWWX/p207qnAHBkZ1PktH3lN797B0aWTYAcNmHCJRmixfIXURAn1NfVoLqqXGlq9FOAa2dIummIkKFtaDZf2hkMZ2aLjcXFJ4nOmDgwVf1eCfgfzs//+kscl+GPmtwOG22XyyV6PB4FGC9NnBR1nyiYfkMp7efz1qO2poo1+r1MVRQKAkoIbeYnkIjvGAIHjMWh1UcygINRQeBWm4PExMZTR1Q0GGPHVKb8b1mp/6+HDmnn++1V+SciLCLQ/QIASE5Oj3PE2OcKlN5FKB2lKgp83nr4vA080NSoKooMxhgB54SHcQw9GLoDzSmlXBQlmC0WwWZ3ErsjCpJkAuNsD1PYBz7W8MH/ffvtMQAIh/CB8E4+CQUfVEDTDP6AeDml5CZK6aUgGEyg9RCQg4FQFzAF7DyvAKaCAEHQ+hdKkgmCJOn9W0rB+QZZUZfUVpZ+UVRUFAAMwZ8xwNNWdMbqMyKH+hsDB7osiReIowVCJhCKsQAdSjjvDYJogFv5ea0FSCMBqQP4McZRxMG3A/IWtcm7Y+vWrX79qpCpVRHmYq3OnHiiF5qcSlWlp6dbfT7R0olj6PYwmRoDzQXdHKEcPoRzxZ+Irlp5xO12U73wREs/b/+W5RwHdblcFNDyMjtT6M1xtlXv2X5+d0JkjxxBBBF0Mf4/OQVEN7xPNr4AAAAASUVORK5CYIKJUE5HDQoaCgAAAA1JSERSAAABAAAAAQAIBgAAAFxyqGYAAEyiSURBVHic7Z15eFTV+ce/55w7M5mZTPaEAAICARVFUZRFwYCACy4VMVrrDi5o1dpara1WpK79acUdSxelIFajYFVAFNCwbxHcQHYFgZB9m8nM3HvO+f1x504mISEJ2SbJ+TxPHjSZe+femfvu73kPoFAoFAqFQqFQKBQKhUKhUCgUCoVCoVAoOhmkvS8gClCfQddGtvcFtCdd4eEn06dPJ9u2bSP5+fnh+80ZM0ZgxgwAEO13aYoogADTSVZWzecjLS1NZmdnC3RyBdHZFAABppPMzC8pAOTk5HB08i9Q0fpkZmZqQNhoSHSiZ6ozKACSlZVF8/PzSU5OjlH7j6NGXZpoGFV9AfSRBP0AeYIESZUS3UHgIBIp7XDNivZHgoBIKUsA4iOU5EspCinIzxLYKwnd56DaT6tXf1pQ+8CsrCwGAJ3BQ+iwCiDiS+ARvybDh48/GYwMl+DnQGIogH6EkFRKKUBIxNclzf+UHfr7UzQbAkLMf2H9IyWEEJBSlgJkLwG+klRuJsS+LoZVbYs0NB1dGXQ0BUAyMzNZ5Bdw+oQJbqePnw9BL5FEjIXEKYxpDACklJAy7LFxEGp+QRIABAEAKURH+wwULYQEQAiVpgKgMiwNUhJAUoAQQgBCKABAcA5A7gTISlCyxEb8X6xevbrEOl9mZqbW0cLOjvLw08zMTBop+MPOvWA0lfQ6SeREQmgfQgikFCGBDwm7FEQITg3dIIahw9CD0A0dghvgBoeUEpwfFTUouhCUMVBCQRkDYwyazQ7NZoOm2aBpNskYk4RQETIkGiEkpBAkhBB5AD6nkrwdDJasyM3N1QHTK8jOzpboAAnmaFcAJCsri1pu/tDMzBRmsGuJILcQSs4mhEIIDgAChApIQQ1DJ8FAgPirfAgE/dCDAXDDgBAhD00idNfmrRMS7R+BojWR4RBQVv9DCCilYEyDzW6H3R6DGKcTdocTNptNmApBEACMUmZ6mkJskxTzoBtzN27M+RnoGIogWp/+Gq7+sGGj+xLNcbuEnMIY6yaFgBBCEso4pKB6MEB9vkpUeb0IBKpgGIYZ2xMCEvoBqoVdxf6KoyAkIgKQ4X+llOFniTEGuyMGLlcsXO5Y2B0xkhAihBCEEEoZo+AGLwXB21wab2xel/MdEN2hQdQpgJDW5AAwcuSENE7EQwS4nTEWxzkHJDihhBiGTr2VFaisKEPAX2XGZ4SAUgIzsUMitLtCcfxEPktCCEBKUMbgcMTAHRsHtycONptdSAkhpdCYpkFwHgQwVxrBpzZuXLUPqPlsRwvRpADC7n5GRoYjObX3PSDkIcZYmmEYIIQahIAF/FWkvKwE3soKGEYQgOmuKYFXtBXWsybNSgGYpsHl9iAuPhExTpcECJdSaIxpkIKXQ+IVPUiey81dVhZSAlFTMYgKBRCpGc8ZOeYiStmzjGpDDMMAQAxKwfxVPlJaUgRvZTmkECCUglKqhF7RrljKQAgOQiicLjcSElPgdMVKQAopJdM0GzjnewH5pw1rl78LRI830O4KIBQfGcOGDYsjzPMUofSeUIbVoJSxgN9HSooL4K2sgJQClDJl7RXRByHh/gFCAKcrFolJqXC63FIIyQmBRimDEPwdIxB8IDd31eFoyA20pwIg06dPJzNmzBDDhl0wltjoLEbpSbquC8YYDMOgJUUFqCgvgRAclLLwh6xQRDumIiCI9cQjKTkNNrtdcM6lptmYEPywlPI3G9etyIYpgwTtVCloFwUQ6f4MHzn+YRA8RQAqpDQoJVpFeSmKCo/ACAZBmRJ8RUeEwPRkORjTkJichviEJEgJw/QGKATnM2Ps/KGcnByjvUKCNlcAkS4/WNy/NY1N1vWgoJSBc4MW5h9GZUUpCFExvqLjY4WrnHO43R6kdOsOu90hOOfSZrMzzo2VPBi8YfPmVQcs2WjT62vLN7NucPjw8wcQZn+fMnq6HtQNpmnM560gBUcOQteDoExTFl/RqSCEgHMOxhhS0rrDE5cIzrmhaUyTQvwsDCNr48ac9W2tBNpMAVg3NnTEmPNsVHsfhKRzzg3GqFZclI+SonwABIRSJfyKzonVri4k4hOSkJLWPRQSEI0Q+ITQr9+4LufDtlQCbaIAwsI/PHOMTbMtklK6pJQcAMvPO4iK8lIwxtriUhSK9ocQcMOA2x2LtO69wBgTUkpKKYNhBK/bvCHnv0OHDrVZawta9VJa+w1qCD+zLZKQLgCcc87yDv4Ev9+nXH5Fl8MKCWx2O7r36AO7wyFC1S5qGOK6zRtW/LctPIFWVQD1CL/Q9SDNO7gfwWAAjDGV6FN0SQgh4IJDYxq69egNp9MlhRDSVAKmJ9DaSoC21omzsrJYTk6Occ4554+0aRHCHwzSQwf2IRgMgCrhV3RhpJQwq18ch3/+EVU+L6GUEiEMoWn2d84ePvaqnJwcwxpJ1hq0jgKYPp1mZ2fzM0dkZjCbfaGUptuv60F66Od94Jyb9X0l/IqujpQgxCx3Hz74U0gJMAjBBdPYvHPOHTfS6hNojbdvDQVAAODcc8/12In2IaGkm5QyFPPvh2EYKtOvUNSgWgkcOXwAgYCfErP5zUlAFp599uheZpPQ9BaX15Y+IcnMzGSYMUMY0jGHaexUw+AGAJZ38Kew26+EX6GojakEODeQd3A/OOdUSskZJd2oTXt/0KAse1bWNqttuMVoUQVgDfE4Z/jYhzWbfZJh6DplVMvPOxjK9ivhVyjqR4JQBl0P4sihAwAhzDC4oWn2YbFxRS9mZ2fzzMzMFg0FWkwBWEm/YedeMJpp7Gk9qBuUalpJUT4qy0tVqU+haAyhYSNVvkoUHjkExpim67qh2bS7ho0ce11L5wNayp0gyMqiE0pLY8oq+TeU0n5SQlT5Kunhgz+Gp6oqFIpGQggEN5CWfgLi4pOEOW8AFUTg1PXrVxwCphNgRrNXELaIZGZlZVFkZ/PSCuP/NM3WTwhpcG7Q/CMHEQUjBxSKjkeoRFiYfxiBQBUFiKRUixeQbwCQoXxAs2m2ArCWMQ4794KxjGl367puEEq0wvzDMPSgmfFXKBRNhxAIIVB45BAIATMMw9BstsuGjRh7U3Z2Nm+JUKC50kkGDRokBw0aZJeSvApIUEppZXkpKitU3K9QNItwPsCL0pJCMMYo51yAkOfPOWdccvagQRLNlOFmHZyVlUVnzJghYuO6/dqmaYM4FwbnBi0qPGLG/Ur4FYrmEVICJUUFCAaqqJQQmmZLJVROx4wZIisrq1mhQHMOpgDkiBEXJgpi7AJIAqUEBUcO0bKSIlBNWX+FokUIJQTdsfHo3rO3FEJIQggXFKdtWr18V3MSgsftAYQ0jxTQ/8Q0LQmQMuCvohXlparer1C0JFKCUg2+ynJ4KysIIURSymww+DNoZkLwOA+cToEZ8uzRo0+ghu0HADGUUpJ3aD+prChTsb9C0QpIIeBwutCzV19IKQUhlIDyczas/uKryC30msJxeQCZmV9SAJLqtrs1zeYihAp/lY94KyvM6b1K+BWKFocwBn+VD97KchBCBaWUCAMPohljxY/HAyAAMGrUqIQgt+8ESDKlBHmHDhCV+VcoWpcIL0CaS+lJkErjtPXrc3aHPPMm5QKa7AGEepGlzh3XaZqWAkjh91cRn7dcWX+FopUhjCFQ5YPPW0kIoZxpzCHB7gTCnnnTztfkK5AgeBxk2NKxuZSxMwCIgiOHWFlpkbL+CkUbIISAO9aD9J69BSSoFDLP72EZ33z+uRfWhgSNpEkaIysri4FAnv3Z2BGUsSFCCGkYOvNWVqi6v0LRRlBKUeXzIhgImEuGNS3dXskvB8IeeuPP1ZQX5+fnEwAgwE2EUBDKhLVLr2r5VSjaCEIgBEdleZm5eQ6kpJA3AUDOmDFNygE0JQQgAOSIESOcHM7dlNIeAMShn3+kVT4vqFIACkWbIaWEzWbHCX36SUIoEVJW2QjNWLt22SGYhr1RiqDRUpuVlUUBgJOY8xnTeiA04DPgr1LCr1C0MYQQ6HoAfr+fAMTQmOYMSn4ZzKlcjRbIRr+w2v2nlxJKJAgVPl8lhODm5p0KhaLtCO056KssByEEgJQU5FIAMi0trdHJuMZKLgFML+DHA4XfMMYGSSnF4YP7qc9boTwAhaIdkFLCbnegZ+9+khBCpBBFEN5+GzduLEcjqwGNlNzpBIDcd7AwgxByspQShqGTgL8qpH0UCkVbY4UBwWCAABCUsWQw99lAdcjeEI16kdVgQDgZyZhGAWIEAwEihKEUgELRXoQGhgT8VQCoIJRKSDIaqA7ZG6JJvjuhGGa9sb/KBymkiv8VinbGX+UDiCSQkkiYMprTyDxAoxRATk6OtcroLCklIAUJBKpM4VfNPwpF+xDaVSgY8EMKQaSUIJCDL774YgfMlYENWufGKAACQA4dOj5eQg6QkBCcUz0YVO6/QtHOEEJgGDq4YRBzbRB6lPh8vc2/Tm8JBWCehDr0vpTQJEhIgxvgXMX/CkU0IASHrgcJAE6pxoRuOwkAGjMopEEFEF5hJFhfas73F4auEymbPZJcoVA0l1A/gK4HAUIkoQSSywygcYnAxicBJfqBEoAQaehBc1tv5QEoFO0KAQAJGHrQ/IUECJP9G3t8oxUAIbKX9d+6rptv1PjrVCgUrYAEAFItk6FfngA0rhLQaAUgQdIgzXcUwgBIM+YQKRSKliGU+RPCACBCUklSAADmvgHHpEEFYC0vJESmmicXxDBCFQZVAlQo2h1CCLjBq0uBBMkAgBkzBBpw1Bv2AB5/PCTlxGn9SiUAFYroQkYYYyllTGZmptaY4xpSAASEyNBZU6WUkEIQwbkqASoUUYQQAkKIkLAiMRAIxDXmuCa0AhPl7ysUHQOpaVrLtQIrFIrOiVIACkUXRikAhaILoxSAQtGFUQpAoejCKAWgUHRhlAJQKLowSgEoFF2YRrULKhSdjcZ2sspOvt5FKQBFp4IQEhbuyP+WUtb4CbXO1ivglFIQQsL/Wj+1z9PRUQpA0SGJFEpLMIUQ4JxD13UYhgHOOYQwF65RSqFpGjRNg8PhAGMMMTExsNvtdZ7f5/PBMAwEAgEEg0Houg4pJSilsNvtsNvtsNlsAHBMRRLtKAWgiHpqCzvnHIZhIBjUoetBcM7BGIPT6URcXBxSUpKRlpaG9PR0nHBCT6Snd0NKSgpSUlLg8XgQFxcHu90Gl8uFmBgnQmvoQ+9m/ndFRQWCwSDKy8tRXFyMw4cPY//+A9i1azd++GEH9u/fj6KiYkgp4HQ6ERMTE762joRSAIqoI9Lttix6pBV2Op1ISUlB9+7pOOmkkzBw4ABkZGTgxBP7ID09HSkpyfVa9sYSH1//YjrOOfbvP4AtW7biyy9zsGrVauzatQtCCHg8HjDGOowiUApA0e5YAg+YwlVV5Ucg4IcQAjExTqSlpaJv3xMxaNApGDx4MAYPPg19+56IlJSUepN5VkhgueaReQGLYyUCa62vD/9LCAFjDH37noi+fU/EVVddCa/XizVr1mLu3LexdOlnKCkpRUJCPACEQ5BoRSkARZtTnVwDDIOjqqoKfr8fABAXF4f+/fti8ODBGDr0TAwdOhQnnXQSkpOT6jwX5zwsmLUTgIyxZl1jfdROArrdblx44QRceOEEfPvtd3j++b/hgw8Wwm53ICbGEdXegFIAilYnMpvOOUcgEIDf74cQEvHxcTjppIE488whGDlyJM4+eygyMvrD4XDUOEekRY8MEZoj5M25n0gFYV0bIQSDB5+GOXPexJVX/gIPPvgw8vLyEB8fD8Mw2vw6G4NSAF2MhurfLZXNtoQeMCfWVlRUwDAMOJ1O9O17Is466yyMHj0K55xzNgYOHBDOqFtEWnZL4FtS2Btzn43tFYi8NktJTZp0Jc466yzccssUbNiwCYmJCVGpBJQC6KSYgmNZqpplMinlUW4pYyz8IFsC19SaN6UUlFIIIeD3+8NufWpqKkaNOg+jR4/CqFHn4bTTToPL5axxrHldCF9zc4S99jVH5gEiFUpjsAS6dphR3/GW0jMMA3369MZHHy3EpElXY9269YiPj4+6cEApgE5C5MMthEAwGEQgEICuGwAkNE1DTEwM3G4X7HYHYmPd1pGQUsLrrUQgEITP54Pf74eum1u/2Wxm3dxut4fPHSlcltBzzuHzVcHvr4LD4UDfvidi+PBhGD9+PEaOHI5evXrVuN6WEPjaCqp2486xMGv8QRiGDq/XF3q9eY7Y2Njw52UJdG0sQaaU1bk/jqZp4JzD4/Fg7tw5GDt2PPLz8+FwOKIqMagUQAfHEkBd1+Hz+aDrOhyOGHTvno6BAwdg4MABGDBgAPr06YMePbojKSkJMTEOuN1umDNfEVIAXvj9fhQVmTXvH3/8Cbt27cLOneZPXl4eAoEAbDY7XC4nbDYbOOfwen0IBPxwu9045ZSTMH78OFx44QScddZZEUoGEEJCCH7c7rzpwUhIKRoU9MrKSuTn5yMv7wiOHDmCn38+iMOH83DkyBEUF5egrKwUPp8PPl8VDMOAz+cFITSsRGJjY2Gz2RAfH4fExET06NEdffr0wcCBA3HyySchI6N/jeu3+hBqwxiDYRjo3j0dL788E1dddc1RuY32RimADoglAJbgBgIBJCUlYfTo0cjMHI1Ro87DoEGnICmp7sx5XbhcLgBAr169MGTIGTX+VlRUjO3bt2HVqjVYuXIVtm79GoWFhXC73Rgy5HRceOEEXHzxRTjjjNNrxPKWlbSul9LGPW61LXt1eEIQuX6ttLQU+/fvx65du7Fz5y7s3bsPP/74Iw4fzkNxcTG8Xi+CQR2ccxBSrSyrwxyzEsEYC3k0phdQVlYWDpOsHyEkNI0hLi4OJ554IoYPPwdXXTUJmZnngzEWTgLWVkiapsEwOC68cAImT56E997LRmJiYtSEAg0FQuYnAmDYiAt+oIyeJDgXBw/so8FgQI0Gb2Msy2kl1ex2B4YOPROTJl2Jiy++CAMGZNR4fWTmvHaJrC4iY+baLnUkO3fuwsaNm3DKKSfjrLPOrPH3ate48XE2ULOdti5rWlRUhD179uK7777HN998i+3bt+Onn/ajoKAAPp8PQohwu6/NZoOmaWHFEbkeoK5/68I8pOZnZikFvz+AQMAPm82GYcOG4f7778Xll18WPmft++bc9HzWrFmLiRMvh9vtbtEwwFSSGk7o3U8ym40Izkscmt5/9erVJYiQ4Trvs4FzKwUQJVjuZHl5ORITEzFx4iW45ZabMHr0qPBrzAdUhK1dS30/1YoEYOzo8/LQPhGNib1rn9O6t5rnE9i3bx+++eZb5ObmYuvWr7Fr127k5+ejqqoqlJuwhfvx60paWu/RGkS+X2VlJXTdwJQpt2DmzOfDHYh1fQ66ruO88zKxc+dOOJ3OFlMCzVEAKgSIcqyGmZKSEsTHx2PatDtx11134qSTBoZfYwmgaQFbvi5eO2a3VtI1JZ6PXIUXWXGw2Lt3L776agvWrFmH9es34KeffkJJSSmE4LDZbHA4HKEkpvuoEKGt3elIwfV4PCCEYNasN6DrOmbPnlWvF2B6DGfjm2++gdvtQjTkApUCiGI0TYPX64WuG5g8eTIefvhBnHbaqQBqCn1bN8NYsXRjsZJkkb0Bhw/nYfPmXKxZswbr1m3Arl27UFJSAiklHA4HHA4HEhMTQAipUXmItlq6pXx69uyJuXPn4Ve/+iXGjh1zVGLQ8kYGDx4MIaJn5aBSAFGIJSSFhYU47bRTMWPG47jssokAqgW/PTrgjhdrccxXX21BTs5KrFy5Ct999z3y8vLAOQ9b98TERABoN8veHMxrBpYvX4GxY8ccFX5YHkFKSnJUfXdKAUQZjLFQq2wA99xzN6ZP/zPi4uLqjZejFUsAioqK8cQTT2L16jXYv/8AysrKYLfbERMTg4SEmha+Iwl8bSy3v7i4GED9ida4uDgwRqJmY201EzCK0DQN5eXl8HhiMXfuW/jb355DXFxcOIvcFLe7vTGTZGaMPHjwYPz880EEAgF0794dHo8n3ChjGEaHHqhhYd6vQEJCtRdTF6WlZeA8CoL/EB3nierkaJqGoqIinHXWWVi2bCmuuurKcNtuR7H6taGUwOGw47bbpmD16hycfvrpOHLkCBijHV7g64IQglNOObnOv1n3W1JSEq7URANKAUQBmqahoKAAV101CUuWfIyMjAwYhhFOnHV0DMPAgAEZWLLkE/ziF1cgP78AmtZ5ok9CCHRdR2JiIs4771wAOMpbs77HXbt2h3sMogGlANoZxhgKCwsxdeqtePvt/8DtdoNz3qkEpLovPhbvvDMPt9xyEwoLCzusZ1MbSikqKysxevQo9OvXN1wirf0aKSW2bNkCu90eNesBlAJoRyy3/7e//Q1mzXqtRp28s2G1ywLA7Nlv4L777kFRUVGnUXSEENx22xQAR8f/VpvwTz/tx/btP7RoE1BzUQqgnbDc/qlTb8Wzzz5do67fWYkcCvLcc3/FzTffhIKCjh0OMMZQXl6O0aNHYcKE8XUqcEvYP/vscxQUFB41+6A96bxPWxRjWf6srKvx6qsvh7P8nSHebwhLyXEuMGvWq5g06UoUFRV3WCVglf8eeeSP4fbg2lgKYeHCD2G326LG+gNKAbQ5jDGUlZVj2LBz8I9/vNHkHvrOgHm/pkfwr3/NxtChZ6K8vLzDhT6mIi/GzTebazLqWhZs9TZs3LgJ69ath8fjUQqgq0IpRTAYRHJyIt56699wuVwQQnZqt78+rOEisbGxmDPn30hISEAwGOwwipBSCp/Ph4EDB+Avf5leZ+LPghCCv//9HwgEom8BXdd78tqZqqoqvPLKS+jXr2+o1Nd1vwJrhWNGRgZefnkmfD5fh1KGgUAQL700E0lJSfUuAGKMYfPmXHzwwcKoHAnWcT7tDo6maSguLsbdd0/DFVdcDsMwOmzc25KYAzMMTJp0Je644/YOURmw2WwoLCzEww8/hHHjxsIw6p4IBJg5gieeeAq6rkelcou+K+qEUErh9Xpx6qmD8Nhjf+60pb7jxSoR/uUv03HyySdHtSdgs9mQn1+Aq6+ejMceeyRk5Y++Vsv6z5//X3z66VIkJMRFnfUHlAJoEwghCAZ1PPvs0/B4Yut0F7syVvY8Li4OzzzzZFTGyoDprZSWlmLEiGHhvo26qjdWPiA/vwAzZvwFsbGxUdX/H4lSAK0MYwwlJSWYPHkSLrxwQr0DJLs61pLhiRMvwZVX/gIlJaVR9TkxxlBZ6UXPnj0xf/5cJCTE16vIrcafBx54EAcO/IyYmJioXfugFEArwzlHXFwcHn30T8ryN4D12Tz66J/g8bijxmVmjKGqqgrx8XF4//13ccIJJ4R7N2pj5XbeeGM23n03G0lJSVE3xCQSpQBaEctlvP7663DSSQOPWSpSILy/wKBBp+CXv7wWpaVl7Z4QtOYz2O12zJ8/F4MHnxZeqFUbaw3Hpk2b8MgjjyIxMSFqlFh9qKexFTEMA0lJSbjnnl8r699IrHzAvffeg4SE9t1TzxJ+TdOQnf1fjBp1Xr3VGyuxW1BQgClTbgfnokMse1YKoJVwOBwoLi7GxImX1LtCTHE01qq5AQMyMHHiJe3WIcgYg9/vDwv/+eePrlf4LSE3DANTptyOPXv2hlZ1RmfiLxL1RLYw1hr+/PwCpKen45577o7YdELRGKyZgFOn3gqbzdbmVlTTzJg/JiamUcJv5QPuv/8BLF36GRITE6M67o9EKYAWwprOW1ZWhkAggFtvvQlr167EmWcOAYAu3fHXVCyLP3LkCJx55pnwer1t5j2ZY9kqkJychMWLPz6m8APVcf+TTz6Nv//9H0hNTe0wwg8oBdBsCCHQNA1+vx+lpaWYMGE8liz5BLNmvYZevXqp2P84scqlkydPgt8faBMFYLPZUFxcjIEDB+LTTxdhyJAzjjmcxVIMzz//Ap588mmkpqZ0KOEHlAJoFtaecgUFhejduzfmzHkTH374AUaMGF5jf3tF07EEfuLEi5GUlAhd11v1/TRNQ35+PsaOHYNPP/0EGRkZx+zZsIT/3/9+C4888mckJiZG1Sq/xqIUwHFgWX1rE8k//vEhrFy5AllZk8O75nSWeX7thZUMzMjIwJAhZ6CqqqpVwihrj4WCggLccsvNWLjwfaSmpjZK+OfM+Q/uvfc3SExMrLElWUdCKYAmomkadF1HYWERJkwYj+XLl2LGjOnhlV4dbXx3NGPV0EePHhVaKtyyn6u1BqG4uASPPfYoZs+eBYfDUe9aDWtnIk3T8K9/vYlf//o+xMbGhv/WEYnuZVdRhCXURUVF6N27F55//q+49dZbAFTv/hpNraudAcuDOv/80bDbHS3qYmuahsrKStjtdvzrX7Nx/fXXhVt461Lg1rxGTdPw3HN/w6OPPlZjJ6OOilIAjcB6WDgXuOWWm/H4448hPb1bjf3rFS2PJYinnjoI3buno6ioqEXKgjabOcnnpJMG4o03Xg/nbOr7Hi3FwBjDE088haeeeiY8A6AjCz+gQoBjYq30KioqQkZGBt57bz7eeOM1pKd36xJDPNsbqyswKSkJ/fv3QyDQvIlBVniWl5ePK6/8BVas+BwjRgyvt7UXqF7ZJ6XEfffdj7/85clOI/yAUgD1omkafD4fqqqqcP/9v8HKlSswceIlDe7W01kejGjBcvsHDhwIwzj+oRqapiEQCMDr9eIPf3gQ8+fPRVJS0jHLfFZoV1lZieuuuwGzZs1GWlpa+BnoDKgQoBbWA1ZQUIizzhqC//u/Z3H++aMBoMGlvGqpb8tjCZq5mKrpQme57sXFxejbty9effVlXHDBmAbDNyvZt3//Adxww03YsGETunVLha53rDp/QygPIAJN01BVVQWv14vf//53WL78c5x//uhGWX1L+P1+f3iH2M5iJdoTy+U/8cQ+0DStSYnA6j6NAlxyycVYtmwpLrhgTDh8qyuciMz0b9q0GRdddAlyc79CampKpxN+QCkAANVtvIWFRejXry8WLMjG008/AbfbFRbs+mJP62FijGHFii9wwQUTsGfPXgBKAbQE1ueenp6OmBhHoz/T6sStuQnJggXZ6NGje4PJPuvYt976Dy677Bc4fDgPCQkJrd6I1F50eQWgaRqCwSBKS0tx55234csvl2P8+HENWv3Ihp/9+/fjzjvvwhVXTMKuXbvRo0d3APXvEa9oCuZnmJSUGN5S61ifq5Xoy88vwJAhZ+Dzz5fgN7+5t8Ft16x4XwiBP/3pUUyb9msIIeByuTpce29T6NI5AGtgR3p6N8ya9RquueZqAE2L9d988y3MmPEkjhw5Ao/Hg4SEBNjt9ja5/q6Ew+GAzWZDIFD/ugBN0+D1eiGlxO9//zs89tgjcDqdYZe+PsVh/f3AgZ9x22134IsvvkRKSgqEEFE/0KO5dEkFYJV18vMLcOGF4/H666+gT58+DTb0RNaDt2/fjkceeQxLlnwKt9uN5ORkeL1euFxOuN2xbXxHnRdCqseqxcV5UF5eftRrIhO3p546CC+88BzGjh0DAOHmnbqIdPnXrFmLO++8C3v27EVaWlqndflr0+VCAGvlnt/vx5///Cd8/PGHYeFvKNa3FMeLL76MceMuxqefLkVSUlJ4tr2iZYkMswzDqHNasFWu9Xq9uPfeu/Hll8swduyYcAhXn7cQ2bb98suv4vLLr8TPPx9CUlJSlxF+oIt5ANZyzxNPPBGvvfYKxo7NbDA2jLT6X3/9Df7whz9ixYovkZAQj8TEhLDgq3i/5aj9nSxd+hn+8penUFhY3QloTREuKCjAkCFD8PTTT2D8+HEAjh3CWRUbTdNw8OAh/OY3v8XHHy9CQkI8KKVdTpF3CQ/AEuC8vCO4+OKL8MUXn2Ps2Mzwl92QlSCE4OWXX8WFF16M1avXIDU1JfSwdO74sD2IrKrs3bsPU6bchsmTr8V3330X3lZb0zRUVFSAc46HH34IK1Z83ujErXX8Z58twwUXTMCiRYuRkpIMQkiHXM7bXDq9B8AYg67rKC8vx/3334dnn30KmqYdswMssklk167d+N3vfo/PPvsc8fHxiIuLq9dKWF1jXm8lXC5na95Wp8MSPmsQ52uvzcLMmS+hoKAgvOiGUopAIICSkhKMGDEC//d/z2D48GEAGp+41XUdM2Y8gZdffhWMaVE/tru16dQKwLIULpcLb775L1x7bVajykFWLmDevPl45JFHUVBQiJSUFHDOj5kVNh/QIPx+f2vdUqej9vfxySeL8cwzf8XmzZsRFxcX7rsHzJWY6enpmD79UUybdidsNluTErfffvst7r//AaxatQbJyUkA0KWFH+jEIYC1GeeAARn45JP/4dprs8LCW5/Lby0KKSgoxJQpt2Pq1Dvg9VaFY/1jNaFYHoPP50NxcUn4d4q6sWLxyKrKddfdgGuu+SW+++47pKSkhEt3Xq8XXq8XN910I1auXIF7770HNputwcErhlEdws2c+RLGj78YGzduQmpqSjjB2NXplB6ApmkoKCjAxRdfhDff/BeSk5OOOdjRElRN07By5Srcffe92L17N1JSksE5b3SsTwiB3+9HXl4ezjjjdKUA6sHyshhjOHz4MF588RX85z9zUVpahsTEhPDnZoZuFRgxYjimT38U48ZdED7+WINXLKuvaQw7duzAQw/9EUuWLEVCQjw8Hk+Xt/qRdCoPwLQmFAUFBbjttqlYsCAbyckNr/iyLMhLL72CK6+cjJ9//hnJyckNWv3aUEqh6wb27fsRgPIAamN5YOaaiQBeeukVjB49Fi+++BI450hMTABgfm6FhUWIjY3F3/72VyxfvhTjxl1QI8lXfx9/9ZZdr78+CxdccCGWLVseTtx29saeptJpPACrjbO4uAwzZkzHH//4hwbjfcsryMs7gttvn4alS5ciMTGxWeUgQoCdO3dZ/3ecd9O5iIzDpZT473/fxUsvvYotW7YgNjYWKSkpYWVZXl4Om82GadNuxwMP/A69e/cC0HCSz1q3r2kM27f/gIceehhLl36G+Ph4xMe37w5D0UynUACWwPr9fsya9SpuvfXmY7qJkeOdNm/Oxe23T8P27duRlpYGwzCOOzYUQsBms4UVQFffC8D6HK3v4KOPPsZLL72CtWvXwW63h9ttAcDr9ULXdYwZk4lHH/0Tzj13JICGx61FKnld1zFz5ot44YWXUFFRGR7uqax+/XR4BWCVjSilmD9/Li6//LJGxfuMMfzzn//CH//4KILBIJKTk5vdASalhMPhwK5du1BaWoqEhIQuORq8tuCvXbsOzz33Nyxd+jkYo+GyHgAEg0FUVlbizDPPxIMP/g6TJ18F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'
$FontIc='Segoe Fluent Icons, Segoe MDL2 Assets'
$GlyMap=@{Wifi=0xE701;AppDebloat=0xE711;Inspector=0xE721;Presets=0xE8FD;Turbo=0xE945;Essentials=0xE734;Home=0xE80F;All=0xE71D;Booster=0xE74A;OldPC=0xE81C;Gaming=0xE7FC;Graphics=0xE7F4;NVIDIA='N';AMD='A';IntelCPU='i';AMDCPU='R';CPU=0xE950;Power=0xE7E8;System=0xE9D9;Memory=0xEDA2;Network=0xE968;Input=0xE765;Audio=0xE7F6;Visuals=0xE771;Shell=0xE7C3;Privacy=0xE72E;Permissions=0xE722;Browsers=0xE774;Debloat=0xE74D;Services=0xE713;Tasks=0xE916;Cleanup=0xE894;Apps=0xE719;Startup=0xE768;Processes=0xE712;Tools=0xE946;Hub=0xE896;Backup=0xE74E}
function Gly($c){ $v=$GlyMap[$c]; if($v -is [string]){ $v }else{ [string][char]$v } }
$ProtRx='(?i)^(explorer|dwm|winlogon|csrss|lsass|services|svchost|smss|wininit|system|registry|sihost|ctfmon|fontdrvhost|conhost|audiodg|taskhostw|runtimebroker|searchhost|searchapp|startmenuexperiencehost|shellexperiencehost|textinputhost|applicationframehost|securityhealth.*|msmpeng|nissrv|powershell|pwsh|cmd|windowsterminal|taskmgr|mousocoreworker|tiworker|trustedinstaller|wuauclt|usoclient|onedrive|dropbox|googledrivefs|icloud.*|obs.*|streamlabs.*|medal.*|bandicam|xsplit.*|keepass.*|bitwarden|1password|lastpass|autohotkey.*|powertoys.*|startallback|start11|explorerpatcher|rainmeter|translucenttb|easyanticheat.*|beservice|vgc|vgtray|faceitclient.*|vmware.*|vbox.*|virtualbox.*|vmms|docker.*|wsl.*|nv.*|amd.*|radeon.*|igfx.*|intel.*|realtek.*|rtk.*|nahimic.*|logi.*|lghub.*|razer.*|corsair.*|icue|steelseries.*|armoury.*|asus.*|msi.*|lenovo.*|dell.*|acer.*|hotkey.*|synaptics.*|elan.*|touchpad.*|wacom.*|huion.*|voicemeeter.*|eartrumpet|soundswitch.*|teamviewer.*|anydesk.*|parsec.*|sunshine.*|moonlight.*|rustdesk.*|backblaze.*|veeam.*|acronis.*|syncthing.*|nextcloud.*|megasync|resilio.*|.*vpn.*|openvpn.*|wireguard.*|nord.*|proton.*|tailscale.*|zerotier.*|anyconnect.*|forti.*|globalprotect.*|avast.*|avg.*|kaspersky.*|avp|norton.*|mcafee.*|bitdefender.*|malwarebytes.*|mbam.*|eset.*|ekrn|sophos.*|crowdstrike.*|csfalcon.*)$'
$UpdRx='(?i)(update|updater|autoupdate|crashhandler|crashpad_handler|jusched|jucheck|adobeipcbroker|ccxprocess|adobegcclient|yourphone|phoneexperiencehost|gamebar.*|widgets|widgetservice|cortana)'
$ShellRx='(?i)^(explorer|dwm|searchhost|startmenuexperiencehost|shellexperiencehost|applicationframehost|textinputhost)$'
$BootTime=Get-Date; $tickN=0; $AutoRP=-not (Test-Path "$AppDir\norp.flag")

$WinX=@'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
 Title="Obsidian Optimizer" Width="1080" Height="720" MinWidth="900" MinHeight="520" WindowStartupLocation="Manual"
 WindowStyle="None" AllowsTransparency="True" Background="Transparent" FontFamily="Segoe UI" ResizeMode="CanMinimize"
 UseLayoutRounding="True" SnapsToDevicePixels="True" TextOptions.TextFormattingMode="Display" TextOptions.TextRenderingMode="Grayscale">
<Window.Resources>
 <Style x:Key="Ic" TargetType="TextBlock"><Setter Property="FontFamily" Value="Segoe Fluent Icons, Segoe MDL2 Assets"/><Setter Property="FontSize" Value="13"/><Setter Property="VerticalAlignment" Value="Center"/><Setter Property="Margin" Value="0,0,8,0"/></Style>
 <Style TargetType="ScrollBar"><Setter Property="Width" Value="9"/><Setter Property="Background" Value="Transparent"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ScrollBar"><Track x:Name="PART_Track" IsDirectionReversed="True"><Track.Thumb><Thumb><Thumb.Template><ControlTemplate TargetType="Thumb"><Border CornerRadius="4" Background="#33333b" Margin="2,0"/></ControlTemplate></Thumb.Template></Thumb></Track.Thumb></Track></ControlTemplate></Setter.Value></Setter></Style>
 <Style x:Key="Sw" TargetType="ToggleButton"><Setter Property="Width" Value="40"/><Setter Property="Height" Value="22"/><Setter Property="Cursor" Value="Hand"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ToggleButton">
   <Border x:Name="bg" CornerRadius="11" Background="#1c1c1c" BorderBrush="#333333" BorderThickness="1">
    <Ellipse x:Name="kn" Width="14" Height="14" HorizontalAlignment="Left" Margin="4,0,0,0" Fill="#808080"><Ellipse.RenderTransform><TranslateTransform x:Name="tt"/></Ellipse.RenderTransform></Ellipse>
   </Border>
   <ControlTemplate.Triggers><Trigger Property="IsChecked" Value="True">
    <Trigger.EnterActions><BeginStoryboard><Storyboard>
     <DoubleAnimation Storyboard.TargetName="tt" Storyboard.TargetProperty="X" To="18" Duration="0:0:0.2"><DoubleAnimation.EasingFunction><CubicEase EasingMode="EaseOut"/></DoubleAnimation.EasingFunction></DoubleAnimation>
     <ColorAnimation Storyboard.TargetName="bg" Storyboard.TargetProperty="(Border.Background).(SolidColorBrush.Color)" To="#2f6fed" Duration="0:0:0.2"/>
     <ColorAnimation Storyboard.TargetName="bg" Storyboard.TargetProperty="(Border.BorderBrush).(SolidColorBrush.Color)" To="#3b82f6" Duration="0:0:0.2"/>
     <ColorAnimation Storyboard.TargetName="kn" Storyboard.TargetProperty="(Shape.Fill).(SolidColorBrush.Color)" To="#ffffff" Duration="0:0:0.2"/>
    </Storyboard></BeginStoryboard></Trigger.EnterActions>
    <Trigger.ExitActions><BeginStoryboard><Storyboard>
     <DoubleAnimation Storyboard.TargetName="tt" Storyboard.TargetProperty="X" To="0" Duration="0:0:0.2"><DoubleAnimation.EasingFunction><CubicEase EasingMode="EaseOut"/></DoubleAnimation.EasingFunction></DoubleAnimation>
     <ColorAnimation Storyboard.TargetName="bg" Storyboard.TargetProperty="(Border.Background).(SolidColorBrush.Color)" To="#1c1c1c" Duration="0:0:0.2"/>
     <ColorAnimation Storyboard.TargetName="bg" Storyboard.TargetProperty="(Border.BorderBrush).(SolidColorBrush.Color)" To="#333333" Duration="0:0:0.2"/>
     <ColorAnimation Storyboard.TargetName="kn" Storyboard.TargetProperty="(Shape.Fill).(SolidColorBrush.Color)" To="#808080" Duration="0:0:0.2"/>
    </Storyboard></BeginStoryboard></Trigger.ExitActions>
   </Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
 <Style x:Key="Btn" TargetType="Button"><Setter Property="Foreground" Value="#d4d4d8"/><Setter Property="Background" Value="#1c1c1c"/><Setter Property="Padding" Value="14,7"/><Setter Property="Margin" Value="6,0,0,0"/><Setter Property="Cursor" Value="Hand"/><Setter Property="FontSize" Value="12"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button">
   <Grid>
    <Border CornerRadius="8" Background="Black" Opacity="0.2" Margin="0,1,0,-1"/>
    <Border x:Name="b" CornerRadius="8" Background="{TemplateBinding Background}" BorderBrush="#2d2d2d" BorderThickness="1" Padding="{TemplateBinding Padding}"><ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/></Border>
   </Grid>
   <ControlTemplate.Triggers>
    <Trigger Property="IsMouseOver" Value="True">
     <Trigger.EnterActions><BeginStoryboard><Storyboard><ColorAnimation Storyboard.TargetName="b" Storyboard.TargetProperty="(Border.BorderBrush).(SolidColorBrush.Color)" To="#3b82f6" Duration="0:0:0.15"/></Storyboard></BeginStoryboard></Trigger.EnterActions>
     <Trigger.ExitActions><BeginStoryboard><Storyboard><ColorAnimation Storyboard.TargetName="b" Storyboard.TargetProperty="(Border.BorderBrush).(SolidColorBrush.Color)" To="#2d2d2d" Duration="0:0:0.15"/></Storyboard></BeginStoryboard></Trigger.ExitActions>
    </Trigger>
    <Trigger Property="IsPressed" Value="True"><Setter TargetName="b" Property="Opacity" Value="0.7"/></Trigger>
    <Trigger Property="IsEnabled" Value="False"><Setter TargetName="b" Property="Opacity" Value="0.5"/></Trigger>
   </ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
 <Style x:Key="Hero" TargetType="Button"><Setter Property="Foreground" Value="#e4e4e7"/><Setter Property="Cursor" Value="Hand"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button">
   <Border x:Name="b" CornerRadius="6" Background="#1b1b1b" BorderBrush="#2d2d2d" BorderThickness="1" Padding="18,0"><ContentPresenter VerticalAlignment="Center"/></Border>
   <ControlTemplate.Triggers>

    <Trigger Property="IsMouseOver" Value="True">
     <Trigger.EnterActions><BeginStoryboard><Storyboard><ColorAnimation Storyboard.TargetName="b" Storyboard.TargetProperty="(Border.Background).(SolidColorBrush.Color)" To="#262626" Duration="0:0:0.18"/></Storyboard></BeginStoryboard></Trigger.EnterActions>
     <Trigger.ExitActions><BeginStoryboard><Storyboard><ColorAnimation Storyboard.TargetName="b" Storyboard.TargetProperty="(Border.Background).(SolidColorBrush.Color)" To="#1b1b1b" Duration="0:0:0.25"/></Storyboard></BeginStoryboard></Trigger.ExitActions>
    </Trigger>
    <Trigger Property="IsPressed" Value="True"><Setter TargetName="b" Property="Opacity" Value="0.85"/></Trigger>
    <Trigger Property="IsEnabled" Value="False"><Setter TargetName="b" Property="Opacity" Value="0.65"/></Trigger>
   </ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
 <Style x:Key="Nav" TargetType="Button"><Setter Property="Foreground" Value="#a0a0a0"/><Setter Property="Height" Value="32"/><Setter Property="Margin" Value="0,0,0,2"/><Setter Property="Cursor" Value="Hand"/><Setter Property="FontSize" Value="12.5"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button">
   <Border x:Name="b" CornerRadius="5" BorderThickness="1" BorderBrush="Transparent" Background="Transparent" Padding="10,0"><ContentPresenter VerticalAlignment="Center" HorizontalAlignment="Left"/></Border>
   <ControlTemplate.Triggers>
    <Trigger Property="IsMouseOver" Value="True"><Setter TargetName="b" Property="Background" Value="#1a1a1a"/></Trigger>
    <Trigger Property="Tag" Value="1"><Setter TargetName="b" Property="Background" Value="#222222"/><Setter TargetName="b" Property="BorderBrush" Value="#333333"/><Setter Property="Foreground" Value="#eceff4"/></Trigger>
   </ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
<Style x:Key="Rb" TargetType="RadioButton"><Setter Property="Foreground" Value="#d4d4d8"/><Setter Property="Cursor" Value="Hand"/><Setter Property="Margin" Value="12,0,0,0"/><Setter Property="FontSize" Value="12"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="RadioButton"><StackPanel Orientation="Horizontal" Background="Transparent">
   <Grid Width="16" Height="16"><Ellipse x:Name="o" Fill="#181818" Stroke="#666666" StrokeThickness="1"/><Ellipse x:Name="d" Width="8" Height="8" Fill="#d0d0d0" Opacity="0" RenderTransformOrigin="0.5,0.5"><Ellipse.RenderTransform><ScaleTransform x:Name="sc" ScaleX="0.3" ScaleY="0.3"/></Ellipse.RenderTransform></Ellipse></Grid>
   <ContentPresenter Margin="6,0,0,0" VerticalAlignment="Center"/></StackPanel>
   <ControlTemplate.Triggers><Trigger Property="IsChecked" Value="True">
    <Trigger.EnterActions><BeginStoryboard><Storyboard><DoubleAnimation Storyboard.TargetName="d" Storyboard.TargetProperty="Opacity" To="1" Duration="0:0:0.12"/><DoubleAnimation Storyboard.TargetName="sc" Storyboard.TargetProperty="ScaleX" To="1" Duration="0:0:0.15"/><DoubleAnimation Storyboard.TargetName="sc" Storyboard.TargetProperty="ScaleY" To="1" Duration="0:0:0.15"/><ColorAnimation Storyboard.TargetName="o" Storyboard.TargetProperty="(Shape.Stroke).(SolidColorBrush.Color)" To="#8fa3c4" Duration="0:0:0.15"/></Storyboard></BeginStoryboard></Trigger.EnterActions>
    <Trigger.ExitActions><BeginStoryboard><Storyboard><DoubleAnimation Storyboard.TargetName="d" Storyboard.TargetProperty="Opacity" To="0" Duration="0:0:0.12"/><DoubleAnimation Storyboard.TargetName="sc" Storyboard.TargetProperty="ScaleX" To="0.3" Duration="0:0:0.12"/><DoubleAnimation Storyboard.TargetName="sc" Storyboard.TargetProperty="ScaleY" To="0.3" Duration="0:0:0.12"/><ColorAnimation Storyboard.TargetName="o" Storyboard.TargetProperty="(Shape.Stroke).(SolidColorBrush.Color)" To="#666666" Duration="0:0:0.12"/></Storyboard></BeginStoryboard></Trigger.ExitActions>
   </Trigger><Trigger Property="IsEnabled" Value="False"><Setter Property="Opacity" Value="0.45"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
 <Style x:Key="Tb" TargetType="TextBox"><Setter Property="Foreground" Value="#e4e4e7"/><Setter Property="CaretBrush" Value="#bdbdbd"/><Setter Property="MaxLength" Value="3"/><Setter Property="FontSize" Value="12"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="TextBox"><Border x:Name="b" CornerRadius="6" Background="#181818" BorderBrush="#2d2d2d" BorderThickness="1" Padding="6,4"><ScrollViewer x:Name="PART_ContentHost" HorizontalAlignment="Center"/></Border>
   <ControlTemplate.Triggers><Trigger Property="IsKeyboardFocused" Value="True"><Setter TargetName="b" Property="BorderBrush" Value="#3b82f6"/></Trigger><Trigger Property="IsEnabled" Value="False"><Setter TargetName="b" Property="Opacity" Value="0.5"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
 <Style x:Key="Cb" TargetType="ComboBox"><Setter Property="Foreground" Value="#e4e4e7"/><Setter Property="Height" Value="34"/><Setter Property="Cursor" Value="Hand"/><Setter Property="FontSize" Value="12.5"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ComboBox"><Grid x:Name="rt">
   <ToggleButton x:Name="tg" Focusable="False" ClickMode="Press" IsChecked="{Binding IsDropDownOpen, Mode=TwoWay, RelativeSource={RelativeSource TemplatedParent}}">
    <ToggleButton.Template><ControlTemplate TargetType="ToggleButton"><Border x:Name="bd" CornerRadius="8" Background="#181818" BorderBrush="#2d2d2d" BorderThickness="1"/><ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="bd" Property="BorderBrush" Value="#3b82f6"/></Trigger></ControlTemplate.Triggers></ControlTemplate></ToggleButton.Template>
   </ToggleButton>
   <ContentPresenter Content="{TemplateBinding SelectionBoxItem}" Margin="12,0,32,0" VerticalAlignment="Center" HorizontalAlignment="Left" IsHitTestVisible="False"/>
   <TextBlock Text="&#xE70D;" FontFamily="Segoe Fluent Icons, Segoe MDL2 Assets" FontSize="11" Foreground="#a0a0a0" HorizontalAlignment="Right" VerticalAlignment="Center" Margin="0,0,12,0" IsHitTestVisible="False"/>
   <Popup x:Name="PART_Popup" IsOpen="{TemplateBinding IsDropDownOpen}" Placement="Bottom" AllowsTransparency="True" Focusable="False" PopupAnimation="Fade">
    <Border MinWidth="{Binding ActualWidth, ElementName=tg}" MaxHeight="260" CornerRadius="8" Background="#181818" BorderBrush="#2d2d2d" BorderThickness="1" Margin="0,4,0,0" Padding="4"><ScrollViewer><ItemsPresenter/></ScrollViewer></Border>
   </Popup></Grid><ControlTemplate.Triggers><Trigger Property="IsEnabled" Value="False"><Setter TargetName="rt" Property="Opacity" Value="0.45"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
 <Style TargetType="ComboBoxItem"><Setter Property="Foreground" Value="#d4d4d8"/><Setter Property="Cursor" Value="Hand"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ComboBoxItem"><Border x:Name="b" CornerRadius="6" Padding="10,6" Background="Transparent"><ContentPresenter/></Border>
   <ControlTemplate.Triggers><Trigger Property="IsHighlighted" Value="True"><Setter TargetName="b" Property="Background" Value="#2a2a2a"/></Trigger><Trigger Property="IsSelected" Value="True"><Setter Property="Foreground" Value="#ffffff"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
</Window.Resources>
<Grid x:Name="Stage" Opacity="0">
<Border Margin="13" CornerRadius="6" Background="Black" Opacity="0.07"/><Border Margin="16" CornerRadius="6" Background="Black" Opacity="0.15"/>
<Border x:Name="Root" Margin="18" CornerRadius="10" Background="#0f0f0f" BorderBrush="#2a2a2a" BorderThickness="1">
 <Grid ClipToBounds="True">
  <Grid.RowDefinitions><RowDefinition Height="48"/><RowDefinition Height="*"/><RowDefinition Height="70"/></Grid.RowDefinitions>
  <Grid x:Name="TB" Background="Transparent">
   <StackPanel Orientation="Horizontal" Margin="18,0,0,0" VerticalAlignment="Center">
    <Image x:Name="LogoS" Width="26" Height="26" RenderOptions.BitmapScalingMode="HighQuality"/>
    <TextBlock Text="Obsidian Optimizer" Margin="10,0,0,0" Foreground="#cfcfcf" FontSize="12" VerticalAlignment="Center"/><TextBlock x:Name="VerT" Margin="8,0,0,0" Foreground="#6a6a6a" FontSize="11" VerticalAlignment="Center"/><Button x:Name="BUpd" Style="{StaticResource Btn}" Padding="10,4" Margin="12,0,0,0" Visibility="Collapsed"><TextBlock x:Name="UpdT" Foreground="#7fd88f" FontSize="11"/></Button>
   </StackPanel>
   <StackPanel Orientation="Horizontal" HorizontalAlignment="Right" Margin="0,0,14,0" VerticalAlignment="Center">
    <Button x:Name="BMin" Style="{StaticResource Btn}" Padding="11,6"><TextBlock Style="{StaticResource Ic}" Text="&#xE921;" Margin="0" FontSize="10"/></Button>
    <Button x:Name="BClose" Style="{StaticResource Btn}" Padding="11,6"><TextBlock Style="{StaticResource Ic}" Text="&#xE8BB;" Margin="0" FontSize="10"/></Button>
   </StackPanel>
  </Grid>
  <Grid Grid.Row="1">
   <Grid.ColumnDefinitions><ColumnDefinition Width="208"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
   <Border Background="#0c0c0c" BorderBrush="#242424" BorderThickness="0,1,1,0"><Grid><Grid.RowDefinitions><RowDefinition Height="*"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
    <ScrollViewer VerticalScrollBarVisibility="Auto"><StackPanel x:Name="Nav" Margin="12,14,12,8"/></ScrollViewer>
    <TextBlock x:Name="Sys" Grid.Row="1" Margin="18,6,12,14" Foreground="#666666" FontSize="10.5" TextWrapping="Wrap"/></Grid></Border>
   <Grid Grid.Column="1"><Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="*"/></Grid.RowDefinitions>
    <Grid Margin="24,16,16,8"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
     <StackPanel VerticalAlignment="Center"><TextBlock x:Name="PageTitle" Foreground="#eceff4" FontSize="20" FontWeight="SemiBold"/><TextBlock x:Name="PageSub" TextTrimming="CharacterEllipsis" Foreground="#7a7a7a" FontSize="11.5" Margin="0,2,0,0"/></StackPanel>
     <StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center">
      <Button x:Name="PRec" Style="{StaticResource Btn}"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE735;"/><TextBlock Text="Recommended"/></StackPanel></Button>
      <Button x:Name="PGame" Style="{StaticResource Btn}"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE7FC;"/><TextBlock Text="Gaming"/></StackPanel></Button>
      <Button x:Name="PPriv" Style="{StaticResource Btn}" ToolTip="Privacy preset"><TextBlock Style="{StaticResource Ic}" Text="&#xE72E;" Margin="0"/></Button>
      <Button x:Name="POld" Style="{StaticResource Btn}" ToolTip="Old PC preset"><TextBlock Style="{StaticResource Ic}" Text="&#xE81C;" Margin="0"/></Button>
      <Button x:Name="BClear" Style="{StaticResource Btn}" ToolTip="Clear selection"><TextBlock Style="{StaticResource Ic}" Text="&#xE894;" Margin="0"/></Button>
      <Border CornerRadius="8" BorderBrush="#2d2d2d" BorderThickness="1" Background="#181818" Width="176" Margin="10,0,0,0"><Grid><TextBlock Style="{StaticResource Ic}" Text="&#xE721;" Foreground="#666666" Margin="10,0,0,0" HorizontalAlignment="Left"/><TextBox x:Name="Search" Background="Transparent" BorderThickness="0" Foreground="#d4d4d8" CaretBrush="#bdbdbd" Padding="30,7,8,7" FontSize="12"/><TextBlock x:Name="Ph" Text="Search tweaks" IsHitTestVisible="False" Foreground="#666666" Margin="31,0,0,0" VerticalAlignment="Center" FontSize="12"/></Grid></Border>
     </StackPanel></Grid>
    <Grid x:Name="CpuP" Grid.Row="1" Visibility="Collapsed">
     <ScrollViewer VerticalScrollBarVisibility="Auto"><StackPanel x:Name="CpuRoot" Margin="24,6,18,14" Opacity="0"><StackPanel.RenderTransform><TranslateTransform Y="12"/></StackPanel.RenderTransform>
      <TextBlock x:Name="CpuInfo" Foreground="#9a9a9a" FontSize="12" Margin="2,0,0,4" TextTrimming="CharacterEllipsis"/>
      <Grid>
       <Border Margin="0,9,0,0" CornerRadius="6" BorderBrush="#2d2d2d" BorderThickness="1" Padding="20,26,20,18">
        <StackPanel>
         <Grid><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
          <ComboBox x:Name="PlanBox" Style="{StaticResource Cb}"/>
          <Button x:Name="BMakeActive" Grid.Column="1" Style="{StaticResource Btn}" Margin="12,0,0,0" Padding="16,8" Content="Make Active"/>
          <Button x:Name="BDup" Grid.Column="2" Style="{StaticResource Btn}" Margin="8,0,0,0" Padding="14,8" Content="Duplicate" ToolTip="Creates a copy of this plan so your changes do not touch the original"/>
          <Button x:Name="BDel" Grid.Column="3" Style="{StaticResource Btn}" Margin="8,0,0,0" Padding="14,8" Content="Delete" ToolTip="Deletes this plan (the active plan cannot be deleted)"/></Grid>
         <StackPanel Orientation="Horizontal" Margin="0,14,0,0"><TextBlock Text="Quick fill" Foreground="#9a9a9a" FontSize="12" VerticalAlignment="Center" Margin="0,0,10,0"/>
          <Button x:Name="QfPerf" Style="{StaticResource Btn}" Margin="0" Content="Performance"/><Button x:Name="QfBal" Style="{StaticResource Btn}" Content="Balanced"/><Button x:Name="QfEff" Style="{StaticResource Btn}" Content="Efficiency"/>
          <Button x:Name="QfGame" Style="{StaticResource Btn}" Content="Gaming"/><Button x:Name="QfExt" Style="{StaticResource Btn}" Content="Extreme"/><Button x:Name="QfIns" Style="{StaticResource Btn}" Content="Insane"/><Button x:Name="QfBat" Style="{StaticResource Btn}" Content="Battery"/>
          <TextBlock Text="then press Apply" Foreground="#666666" FontSize="11" VerticalAlignment="Center" Margin="12,0,0,0"/></StackPanel>
         <StackPanel Orientation="Horizontal" Margin="0,12,0,0"><TextBlock Text="One click" Foreground="#9a9a9a" FontSize="12" VerticalAlignment="Center" Margin="0,0,10,0"/><Button x:Name="BExtPlan" Style="{StaticResource Btn}" Margin="0" Content="Create Extreme plan"/><Button x:Name="BInsPlan" Style="{StaticResource Btn}" Content="Create Insane plan"/><TextBlock Text="new plan, all aggressive values written and activated" Foreground="#666666" FontSize="11" VerticalAlignment="Center" Margin="12,0,0,0"/></StackPanel>
         <Grid Margin="0,18,0,0"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="18"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions><ContentControl x:Name="CpuAcHost"/><ContentControl x:Name="CpuDcHost" Grid.Column="2"/></Grid>
         <Grid Margin="0,18,0,0"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
          <TextBlock x:Name="LnkRestore" Grid.Column="1" Text="Restore defaults" Foreground="#9a9a9a" TextDecorations="Underline" Cursor="Hand" VerticalAlignment="Center" ToolTip="Restores the values this app saved before it first changed this plan"/>
          <Button x:Name="BCpuApply" Grid.Column="2" Style="{StaticResource Btn}" Background="#2f6fed" Padding="26,8" HorizontalAlignment="Right" Content="Apply"/></Grid>
         <TextBlock x:Name="CpuStat" Margin="0,14,0,0" Foreground="#bdbdbd" FontSize="12" TextWrapping="Wrap"/>
        </StackPanel></Border>
       <TextBlock x:Name="CpuTitle" Text="CPU Settings for Power Profile" Background="#0f0f0f" Foreground="#d0d0d0" FontSize="12.5" Margin="18,0,0,0" Padding="8,0" HorizontalAlignment="Left" VerticalAlignment="Top"/>
      </Grid>
      <Grid Margin="0,18,0,0"><Border Margin="0,9,0,0" CornerRadius="6" BorderBrush="#2d2d2d" BorderThickness="1" Padding="18,24,18,12"><StackPanel x:Name="CpuAdv"/></Border><TextBlock Text="Advanced power controls" Background="#0f0f0f" Foreground="#d0d0d0" FontSize="12.5" Margin="18,0,0,0" Padding="8,0" HorizontalAlignment="Left" VerticalAlignment="Top"/></Grid>
      <TextBlock Foreground="#7a7a7a" FontSize="11.5" Margin="2,12,0,0" TextWrapping="Wrap" Text="Off keeps every core awake or the CPU at full speed. On lets you choose a percentage. The original values are saved before your first change."/>
      <Grid Margin="0,18,0,0"><Border Margin="0,9,0,0" CornerRadius="6" BorderBrush="#2d2d2d" BorderThickness="1" Padding="18,24,10,6"><StackPanel><TextBlock x:Name="CpuLiveSum" Foreground="#bdbdbd" FontSize="12" Margin="0,0,0,10"/><UniformGrid x:Name="CoreGrid" Columns="4"/></StackPanel></Border>
       <TextBlock Text="Live cores" Background="#0f0f0f" Foreground="#d0d0d0" FontSize="12.5" Margin="18,0,0,0" Padding="8,0" HorizontalAlignment="Left" VerticalAlignment="Top"/></Grid>
     </StackPanel></ScrollViewer>
    </Grid>
    <Grid x:Name="MgrP" Grid.Row="1" Visibility="Collapsed">
     <ScrollViewer VerticalScrollBarVisibility="Auto"><StackPanel Margin="24,6,18,14">
      <Grid Margin="0,0,0,12"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
       <TextBlock x:Name="MgrInfo" Foreground="#9a9a9a" FontSize="12" VerticalAlignment="Center" TextWrapping="Wrap" Margin="0,0,12,0"/>
       <StackPanel Grid.Column="1" Orientation="Horizontal"><Button x:Name="BMgrAdd" Style="{StaticResource Btn}" Visibility="Collapsed"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE710;"/><TextBlock Text="Add a game"/></StackPanel></Button><Button x:Name="BBoostAll" Style="{StaticResource Btn}" Visibility="Collapsed"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE945;"/><TextBlock Text="Boost all"/></StackPanel></Button><Button x:Name="BRestoreAll" Style="{StaticResource Btn}" Visibility="Collapsed"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE7A7;"/><TextBlock Text="Restore all"/></StackPanel></Button><Button x:Name="BMgrRefresh" Style="{StaticResource Btn}"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE72C;"/><TextBlock Text="Refresh"/></StackPanel></Button></StackPanel></Grid>
      <StackPanel x:Name="MgrList"/>
     </StackPanel></ScrollViewer>
    </Grid>
    <Grid x:Name="StartP" Grid.Row="1" Visibility="Collapsed">
     <Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="*"/></Grid.RowDefinitions>
     <StackPanel Margin="24,0,18,6">
      <Grid Margin="0,0,0,8"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
       <Border CornerRadius="8" BorderBrush="#2d2d2d" BorderThickness="1" Background="#181818" Height="34"><Grid><TextBlock Style="{StaticResource Ic}" Text="&#xE721;" Foreground="#666666" Margin="10,0,0,0" HorizontalAlignment="Left"/><TextBox x:Name="StartSearch" Background="Transparent" BorderThickness="0" Foreground="#d4d4d8" CaretBrush="#bdbdbd" Padding="30,8,8,6" FontSize="12"/><TextBlock x:Name="StartPh" Text="Search apps, publishers, paths" IsHitTestVisible="False" Foreground="#666666" Margin="31,0,0,0" VerticalAlignment="Center" FontSize="12"/></Grid></Border>
       <ComboBox x:Name="StartFilter" Grid.Column="1" Style="{StaticResource Cb}" Width="190" Margin="8,0,0,0"/>
       <Button x:Name="BStartScan" Grid.Column="2" Style="{StaticResource Btn}"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE72C;"/><TextBlock Text="Rescan"/></StackPanel></Button>
      </Grid>
      <Grid Margin="0,0,0,6"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
       <StackPanel Orientation="Horizontal" VerticalAlignment="Center">
        <ToggleButton x:Name="StartGroupTg" Style="{StaticResource Sw}" IsChecked="True"/><TextBlock Text="Group by app" Foreground="#9a9a9a" FontSize="11.5" Margin="8,0,18,0" VerticalAlignment="Center" ToolTip="Shows an app and everything that starts it together"/>
        <ToggleButton x:Name="StartWinTg" Style="{StaticResource Sw}"/><TextBlock Text="Show Windows parts" Foreground="#9a9a9a" FontSize="11.5" Margin="8,0,0,0" VerticalAlignment="Center" ToolTip="Essential Windows services and tasks. They are always protected."/>
        <ToggleButton x:Name="StartAllSvcTg" Style="{StaticResource Sw}" Margin="18,0,0,0"/><TextBlock Text="All services" Foreground="#9a9a9a" FontSize="11.5" Margin="8,0,0,0" VerticalAlignment="Center" ToolTip="Also list manual and disabled services (full service manager)"/>
       </StackPanel>
       <StackPanel Grid.Column="1" Orientation="Horizontal">
        <Button x:Name="BStartVerify" Style="{StaticResource Btn}" Content="Verify after restart"/>
        <Button x:Name="BStartRestore" Style="{StaticResource Btn}" Content="Restore all"/>
        <Button x:Name="BStartHelp" Style="{StaticResource Btn}" Content="What is scanned"/>
       </StackPanel></Grid>
      <Border x:Name="StartBanner" Visibility="Collapsed" CornerRadius="8" BorderBrush="#444444" BorderThickness="1" Background="#1a1a1a" Padding="12,8" Margin="0,4,0,6"><Grid><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><TextBlock x:Name="StartBannerT" Foreground="#c9d3e6" FontSize="12" VerticalAlignment="Center" TextWrapping="Wrap"/><Button x:Name="BStartBanner" Grid.Column="1" Style="{StaticResource Btn}" Content="Check now"/></Grid></Border>
      <TextBlock x:Name="StartInfo" Foreground="#9a9a9a" FontSize="11.5" TextWrapping="Wrap" Margin="2,2,0,0"/>
     </StackPanel>
     <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Auto"><StackPanel x:Name="StartList" Margin="24,2,12,12"/></ScrollViewer>
    </Grid>
    <ScrollViewer x:Name="SV" Grid.Row="1" VerticalScrollBarVisibility="Auto" Visibility="Collapsed"><StackPanel x:Name="List" Margin="24,6,12,12"/></ScrollViewer>
    <Grid x:Name="HomeP" Grid.Row="1">
     <Canvas x:Name="Stars" IsHitTestVisible="False" ClipToBounds="True" Visibility="Collapsed"/>
     <ScrollViewer VerticalScrollBarVisibility="Auto"><StackPanel Margin="24,2,18,14">
      <Grid x:Name="HeroG" Height="120" Opacity="0"><Grid.RenderTransform><TranslateTransform Y="12"/></Grid.RenderTransform>
       <Grid.ColumnDefinitions><ColumnDefinition Width="130"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
       <Grid x:Name="LogoG" Width="110" Height="110">
        <Ellipse x:Name="Halo" Width="100" Height="100" Opacity="0.5" Visibility="Collapsed"><Ellipse.Fill><RadialGradientBrush><GradientStop Color="#3b82f6" Offset="0"/><GradientStop Color="#004a5b78" Offset="1"/></RadialGradientBrush></Ellipse.Fill></Ellipse>
        <Image x:Name="LogoBig" Width="84" Height="84" RenderOptions.BitmapScalingMode="HighQuality"><Image.RenderTransform><TranslateTransform/></Image.RenderTransform></Image>
        <Grid x:Name="Orbit" Visibility="Collapsed" RenderTransformOrigin="0.5,0.5"><Grid.RenderTransform><RotateTransform/></Grid.RenderTransform><Ellipse Width="7" Height="7" Fill="#d0d0d0" VerticalAlignment="Top" HorizontalAlignment="Center" Margin="0,6,0,0"/></Grid>
       </Grid>
       <StackPanel Grid.Column="1" VerticalAlignment="Center">
        <TextBlock Text="Welcome back" FontSize="26" FontWeight="SemiBold" Foreground="#f0f0f0"/>
        <TextBlock Text="Pick what you want to do. Everything can be undone." Foreground="#8a8a8a" FontSize="13" Margin="0,4,0,14" TextWrapping="Wrap"/>
        <StackPanel Orientation="Horizontal" Visibility="Collapsed">
         <Border CornerRadius="8" BorderBrush="#33363f" BorderThickness="1" Background="#17181c" Padding="10,4" Margin="0,0,8,0"><TextBlock x:Name="ChipOS" Foreground="#bdbdbd" FontSize="11.5"/></Border>
         <Border CornerRadius="8" BorderBrush="#33363f" BorderThickness="1" Background="#17181c" Padding="10,4" Margin="0,0,8,0"><TextBlock Text="Administrator" Foreground="#bdbdbd" FontSize="11.5"/></Border>
         <Border CornerRadius="8" BorderBrush="#33363f" BorderThickness="1" Background="#17181c" Padding="10,4"><TextBlock x:Name="ChipTw" Foreground="#bdbdbd" FontSize="11.5"/></Border>
        </StackPanel>
       </StackPanel>
      </Grid>
      <UniformGrid x:Name="StatsG" Columns="4" Margin="0,10,0,0" Opacity="0"><UniformGrid.RenderTransform><TranslateTransform Y="12"/></UniformGrid.RenderTransform></UniformGrid>
      <Grid Margin="0,16,0,0"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="14"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
       <Grid x:Name="CleanG" Grid.Column="2" Height="104" Opacity="0"><Grid.RenderTransform><TranslateTransform Y="12"/></Grid.RenderTransform>
       <Grid x:Name="CleanGlow" Opacity="0.5" Visibility="Collapsed"><Border Margin="6,8" CornerRadius="6" Background="#3b82f6" Opacity="0.10"/><Border Margin="10,10" CornerRadius="6" Background="#3b82f6" Opacity="0.14"/><Border Margin="14,12" CornerRadius="6" Background="#3b82f6" Opacity="0.18"/></Grid>
       <Button x:Name="BClean" Style="{StaticResource Hero}"><Grid>
        <Grid.ColumnDefinitions><ColumnDefinition Width="Auto"/><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
        <Border Width="48" Height="48" CornerRadius="24" BorderThickness="0" Background="Transparent"><TextBlock x:Name="CleanIc" Style="{StaticResource Ic}" Text="&#xE945;" FontSize="22" Margin="0" HorizontalAlignment="Center" Foreground="#eceff4" RenderTransformOrigin="0.5,0.5"><TextBlock.RenderTransform><RotateTransform/></TextBlock.RenderTransform></TextBlock></Border>
        <StackPanel Grid.Column="1" Margin="18,0,0,0" VerticalAlignment="Center"><TextBlock x:Name="CleanT" Text="RAM AND CPU CLEANER" FontSize="17" FontWeight="SemiBold" Foreground="#eceff4"/><TextBlock Text="Frees memory and CPU in one click." Foreground="#8a8a8a" FontSize="11.5" Margin="0,3,0,0" TextWrapping="Wrap"/></StackPanel>
        <TextBlock Grid.Column="2" Style="{StaticResource Ic}" Text="&#xE76C;" Foreground="#a0a0a0" Margin="12,0,0,0"/>
       </Grid></Button>
      </Grid>
             <Grid x:Name="ScanG" Grid.Column="0" Height="104">
        <Button x:Name="BScan" Style="{StaticResource Hero}"><Grid>
         <Grid.ColumnDefinitions><ColumnDefinition Width="Auto"/><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
         <Border Width="48" Height="48" CornerRadius="24" BorderThickness="0" Background="Transparent"><TextBlock Style="{StaticResource Ic}" Text="&#xE721;" FontSize="22" Margin="0" HorizontalAlignment="Center" Foreground="#eceff4"/></Border>
         <StackPanel Grid.Column="1" Margin="18,0,0,0" VerticalAlignment="Center"><TextBlock Text="SMART SCAN" FontSize="17" FontWeight="SemiBold" Foreground="#eceff4"/><TextBlock Text="Finds the best tweaks for your PC." Foreground="#8a8a8a" FontSize="11.5" Margin="0,3,0,0" TextWrapping="Wrap"/></StackPanel>
         <TextBlock Grid.Column="2" Style="{StaticResource Ic}" Text="&#xE76C;" Foreground="#a0a0a0" Margin="12,0,0,0"/>
        </Grid></Button>
       </Grid>
</Grid>
       <UniformGrid Columns="4" Margin="0,14,0,0">
        <Button x:Name="QTurbo" Style="{StaticResource Hero}" Height="64" Margin="0,0,10,0"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE945;" FontSize="20" Foreground="#b0b0b0" Margin="0,0,12,0"/><StackPanel VerticalAlignment="Center"><TextBlock Text="Turbo Mode" FontSize="14" FontWeight="SemiBold" Foreground="#eceff4"/><TextBlock Text="Extreme game mode" FontSize="11" Foreground="#8a8a8a"/></StackPanel></StackPanel></Button>
        <Button x:Name="QBoost" Style="{StaticResource Hero}" Height="64" Margin="0,0,10,0"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE74A;" FontSize="20" Foreground="#b0b0b0" Margin="0,0,12,0"/><StackPanel VerticalAlignment="Center"><TextBlock Text="Game Booster" FontSize="14" FontWeight="SemiBold" Foreground="#eceff4"/><TextBlock Text="Potato graphics, max FPS" FontSize="11" Foreground="#8a8a8a"/></StackPanel></StackPanel></Button>
        <Button x:Name="QEss" Style="{StaticResource Hero}" Height="64" Margin="0,0,10,0"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE734;" FontSize="20" Foreground="#b0b0b0" Margin="0,0,12,0"/><StackPanel VerticalAlignment="Center"><TextBlock Text="Essentials" FontSize="14" FontWeight="SemiBold" Foreground="#eceff4"/><TextBlock Text="The tweaks that matter" FontSize="11" Foreground="#8a8a8a"/></StackPanel></StackPanel></Button>
        <Button x:Name="QWifi" Style="{StaticResource Hero}" Height="64"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE701;" FontSize="20" Foreground="#b0b0b0" Margin="0,0,12,0"/><StackPanel VerticalAlignment="Center"><TextBlock Text="Wi-Fi Boost" FontSize="14" FontWeight="SemiBold" Foreground="#eceff4"/><TextBlock Text="Faster connection" FontSize="11" Foreground="#8a8a8a"/></StackPanel></StackPanel></Button>
       </UniformGrid>
      <StackPanel x:Name="HomeLow" Opacity="0"><StackPanel.RenderTransform><TranslateTransform Y="12"/></StackPanel.RenderTransform>
       <TextBlock x:Name="ResultT" Foreground="#bdbdbd" FontSize="12" Margin="2,12,0,0" TextWrapping="Wrap"/>
       <Button x:Name="QOpts" Style="{StaticResource Btn}" Margin="0,14,0,0" HorizontalAlignment="Left"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE713;"/><TextBlock Text="Options"/></StackPanel></Button>
       <StackPanel x:Name="HomeOpts" Visibility="Collapsed"><StackPanel Orientation="Horizontal" Margin="2,14,0,0"><ToggleButton x:Name="DeepTg" Style="{StaticResource Sw}" IsChecked="True"/><TextBlock Text="Include hidden tray apps" ToolTip="VPNs, security tools, sync clients, drivers and anything tied to a fullscreen app are always protected." Foreground="#9a9a9a" FontSize="11.5" Margin="10,0,0,0" VerticalAlignment="Center" TextWrapping="Wrap" MaxWidth="560"/></StackPanel>
       <StackPanel Orientation="Horizontal" Margin="2,10,0,0"><ToggleButton x:Name="ReapplyTg" Style="{StaticResource Sw}" IsChecked="True"/><TextBlock Text="Re-apply my tweaks when the app opens" ToolTip="Windows and updates sometimes reset tweaks." Foreground="#9a9a9a" FontSize="11.5" Margin="10,0,0,0" VerticalAlignment="Center" TextWrapping="Wrap" MaxWidth="560"/></StackPanel>
       <StackPanel Orientation="Horizontal" Margin="2,10,0,0"><ToggleButton x:Name="BgTg" Style="{StaticResource Sw}"/><TextBlock Text="Keep my tweaks applied in the background" ToolTip="Adds one scheduled task that runs at sign-in and every 4 hours." Foreground="#9a9a9a" FontSize="11.5" Margin="10,0,0,0" VerticalAlignment="Center" TextWrapping="Wrap" MaxWidth="560"/></StackPanel>
       <StackPanel Orientation="Horizontal" Margin="0,14,0,0">
        <Button x:Name="QBrowse" Style="{StaticResource Btn}" Margin="0"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE71D;"/><TextBlock Text="Browse all tweaks"/></StackPanel></Button>
        <Button x:Name="QGame" Style="{StaticResource Btn}"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE7FC;"/><TextBlock Text="Gaming preset"/></StackPanel></Button>
        <Button x:Name="QLog" Style="{StaticResource Btn}"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE838;"/><TextBlock Text="Open log folder"/></StackPanel></Button>
       </StackPanel></StackPanel>
      </StackPanel>
     </StackPanel></ScrollViewer>
    </Grid>
   </Grid>
  </Grid>
  <Border Grid.Row="2" BorderBrush="#242424" BorderThickness="0,1,0,0"><Grid Margin="24,0,18,0"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
   <StackPanel VerticalAlignment="Center"><TextBlock x:Name="Status" Foreground="#a0a0a0" FontSize="12" TextTrimming="CharacterEllipsis" MaxWidth="400" HorizontalAlignment="Left"/>
    <Border x:Name="Track" Height="4" CornerRadius="2" Background="#1c1c1c" Margin="0,9,0,0" Width="300" HorizontalAlignment="Left"><Border x:Name="Fill" Width="0" HorizontalAlignment="Left" CornerRadius="2" Background="#3b82f6"/></Border></StackPanel>
   <StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center">
    <Button x:Name="BRestore" Style="{StaticResource Btn}"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE777;"/><TextBlock Text="Restore point"/></StackPanel></Button>
    <Button x:Name="BRPToggle" Style="{StaticResource Btn}"><StackPanel Orientation="Horizontal"><TextBlock x:Name="RPI" Style="{StaticResource Ic}" Text="&#xE73E;"/><TextBlock x:Name="RPT" Text="Auto restore: On"/></StackPanel></Button>
    <Button x:Name="BApply" Style="{StaticResource Btn}" Background="#2f6fed" Padding="18,8"><StackPanel Orientation="Horizontal"><TextBlock Style="{StaticResource Ic}" Text="&#xE73E;"/><TextBlock x:Name="ApplyT" Text="Apply changes (0)"/></StackPanel></Button>
   </StackPanel>
  </Grid></Border>
 </Grid>
</Border>
</Grid>
</Window>
'@
$CardX=@'
<Grid xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" Margin="0,0,8,8" Opacity="0">
 <Grid.RenderTransform><TranslateTransform Y="12"/></Grid.RenderTransform>
 <Border Background="Black" Opacity="0.3" CornerRadius="10" Margin="1,2,1,-2"/>
 <Border CornerRadius="10" Background="#181818" BorderBrush="#2a2a2a" BorderThickness="1" Padding="14,9">
  <Border.Triggers>
   <EventTrigger RoutedEvent="Mouse.MouseEnter"><BeginStoryboard><Storyboard><ColorAnimation Storyboard.TargetProperty="(Border.BorderBrush).(SolidColorBrush.Color)" To="#444444" Duration="0:0:0.15"/></Storyboard></BeginStoryboard></EventTrigger>
   <EventTrigger RoutedEvent="Mouse.MouseLeave"><BeginStoryboard><Storyboard><ColorAnimation Storyboard.TargetProperty="(Border.BorderBrush).(SolidColorBrush.Color)" To="#2a2a2a" Duration="0:0:0.2"/></Storyboard></BeginStoryboard></EventTrigger>
  </Border.Triggers>
  <Grid><Grid.ColumnDefinitions><ColumnDefinition Width="Auto"/><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
   <Border Width="32" Height="32" CornerRadius="8" Background="#202020" BorderBrush="#2d2d2d" BorderThickness="1" Margin="0,0,12,0" VerticalAlignment="Center"><TextBlock x:Name="I" FontFamily="Segoe Fluent Icons, Segoe MDL2 Assets" FontSize="15" Foreground="#a0a0a0" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border>
   <StackPanel Grid.Column="1" VerticalAlignment="Center"><TextBlock x:Name="N" Foreground="#eceff4" FontSize="13" FontWeight="SemiBold" TextWrapping="NoWrap" TextTrimming="CharacterEllipsis"/><TextBlock x:Name="D" Foreground="#8a8a8a" FontSize="11.5" Margin="0,2,12,0" TextWrapping="NoWrap" TextTrimming="CharacterEllipsis"/></StackPanel>
   <TextBlock x:Name="K" Grid.Column="2" Foreground="#666666" FontSize="10.5" VerticalAlignment="Center" Margin="0,0,16,0"/>
   <ContentPresenter x:Name="Slot" Grid.Column="3" VerticalAlignment="Center"/>
  </Grid>
 </Border>
</Grid>
'@
$StatX=@'
<Grid xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" Margin="0,0,10,0">
 <Border Background="Black" Opacity="0.3" CornerRadius="10" Margin="1,2,1,-2"/>
 <Border CornerRadius="10" Background="#181818" BorderBrush="#2a2a2a" BorderThickness="1" Padding="14,12">
  <StackPanel>
   <StackPanel Orientation="Horizontal"><TextBlock x:Name="Ic" FontFamily="Segoe Fluent Icons, Segoe MDL2 Assets" Foreground="#a0a0a0" FontSize="13" Margin="0,0,7,0" VerticalAlignment="Center"/><TextBlock x:Name="Lb" Foreground="#8a8a8a" FontSize="11.5"/></StackPanel>
   <TextBlock x:Name="Val" Foreground="#eceff4" FontSize="24" FontWeight="SemiBold" Margin="0,6,0,0"/>
   <TextBlock x:Name="Sub" Foreground="#7a7a7a" FontSize="11" Margin="0,1,0,8" Visibility="Collapsed"/>
   <Border x:Name="Trk" Height="4" CornerRadius="2" Background="#1c1c1c"><Border x:Name="Bar" CornerRadius="2" Background="#3b82f6" RenderTransformOrigin="0,0.5"><Border.RenderTransform><ScaleTransform ScaleX="0"/></Border.RenderTransform></Border></Border>
  </StackPanel>
 </Border>
</Grid>
'@

$SplashSync.Msg='Building interface...'
$Win=[Windows.Markup.XamlReader]::Parse($WinX)
$wa=[Windows.SystemParameters]::WorkArea
if($Win.Height -gt $wa.Height-8){ $Win.Height=[Math]::Max(480,$wa.Height-8) }
if($Win.Width -gt $wa.Width-8){ $Win.Width=[Math]::Max(860,$wa.Width-8) }
$Win.Left=$wa.Left+($wa.Width-$Win.Width)/2; $Win.Top=$wa.Top+($wa.Height-$Win.Height)/2
foreach($n in 'Stage','Nav','Sys','PageTitle','PageSub','Search','Ph','SV','List','Status','Track','Fill','BRestore','BClear','BApply','ApplyT','BMin','BClose','TB','PRec','PGame','PPriv','POld','LogoS','HomeP','HeroG','StatsG','CleanG','HomeLow','Stars','LogoG','Halo','LogoBig','Orbit','CleanGlow','CleanIc','CleanT','BClean','BScan','QTurbo','QBoost','QEss','QWifi','QOpts','HomeOpts','DeepTg','ResultT','QBrowse','QGame','QLog','ChipOS','ChipTw','BRPToggle','RPI','RPT','CpuP','CpuRoot','PlanBox','BMakeActive','CpuAcHost','CpuDcHost','LnkRestore','BCpuApply','CpuStat','CpuTitle','ReapplyTg','BgTg','MgrP','MgrInfo','BMgrRefresh','MgrList','StartAllSvcTg','BMgrAdd','BBoostAll','BRestoreAll','CpuAdv','QfGame','QfExt','QfIns','QfBat','BExtPlan','BInsPlan','StartP','StartSearch','StartPh','StartFilter','BStartScan','StartGroupTg','StartWinTg','BStartVerify','BStartRestore','BStartHelp','StartBanner','StartBannerT','BStartBanner','StartInfo','StartList','CpuInfo','BDup','BDel','QfPerf','QfBal','QfEff','CoreGrid','CpuLiveSum'){ Set-Variable -Name $n -Value $Win.FindName($n) }
function Load-Img($b64){ $bytes=[Convert]::FromBase64String($b64); $ms=New-Object IO.MemoryStream(,$bytes); $bi=New-Object Windows.Media.Imaging.BitmapImage; $bi.BeginInit(); $bi.CacheOption='OnLoad'; $bi.StreamSource=$ms; $bi.EndInit(); $bi.Freeze(); $bi }
$LogoBmp=Load-Img $LogoB64; $LogoS.Source=$LogoBmp; $LogoBig.Source=$LogoBmp; $Win.Icon=$LogoBmp

function Anim($f,$to,$ms,$delay=0,$mode='c'){ $a=New-Object System.Windows.Media.Animation.DoubleAnimation; $a.From=$f; $a.To=$to; $a.Duration=(New-Object System.Windows.Duration([TimeSpan]::FromMilliseconds($ms))); $a.BeginTime=[TimeSpan]::FromMilliseconds($delay)
  if($mode -eq 'c'){ $e=New-Object System.Windows.Media.Animation.CubicEase; $e.EasingMode='EaseOut'; $a.EasingFunction=$e }
  elseif($mode -eq 'io'){ $e=New-Object System.Windows.Media.Animation.SineEase; $e.EasingMode='EaseInOut'; $a.EasingFunction=$e }
  $a }
function Loop($a,$rev=$false){ $a.RepeatBehavior=[System.Windows.Media.Animation.RepeatBehavior]::Forever; $a.AutoReverse=$rev; try{ $a.SetValue([System.Windows.Media.Animation.Timeline]::DesiredFrameRateProperty,30) }catch{}; $a }
function Animate-In($c,$i,$step=16){ $d=[Math]::Min($i*$step,240); $c.BeginAnimation([System.Windows.UIElement]::OpacityProperty,(Anim 0 1 220 $d)); $c.RenderTransform.BeginAnimation([System.Windows.Media.TranslateTransform]::YProperty,(Anim 6 0 220 $d)) }
function Flush{ $Win.Dispatcher.Invoke([Action]{},[System.Windows.Threading.DispatcherPriority]::Render) }
function Say($m){ $Status.Text=$m }
function Progress($f){ $Fill.BeginAnimation([System.Windows.FrameworkElement]::WidthProperty,(Anim $Fill.ActualWidth ($Track.ActualWidth*$f) 200)) }
function Update-Pending{ $n=@($Vis | Where-Object { $_.Type -ne 'A' -and $_.Want -ne $_.Cur }).Count; $ApplyT.Text="Apply changes ($n)" }
function Brush($hex){ (New-Object System.Windows.Media.BrushConverter).ConvertFromString($hex) }

$TbClick={ $x=$this.Tag; $x.Want=[bool]$this.IsChecked; Update-Pending }
$RunClick={ Run-Action $this.Tag }
$CardCache=@{}; $TbCache=@{}; $FillQ=$null; $FillN=0
function New-Card($t){
  $c=[Windows.Markup.XamlReader]::Parse($CardX)
  $c.FindName('N').Text=$t.Name; $c.FindName('D').Text=$t.Desc; $c.FindName('D').ToolTip=$t.Desc; $c.FindName('K').Text=$(if($CatLabel.ContainsKey($t.Cat)){ $CatLabel[$t.Cat] }else{ $t.Cat }); $c.FindName('I').Text=(Gly $t.Cat); $c.FindName('I').Foreground=(Get-CatBrush $t.Cat)
  $slot=$c.FindName('Slot')
  if($t.Type -eq 'A'){
    $b=New-Object Windows.Controls.Button; $b.Style=$Win.FindResource('Btn'); $b.Margin='0'; $b.Tag=$t
    $sp=New-Object Windows.Controls.StackPanel; $sp.Orientation='Horizontal'
    $g=New-Object Windows.Controls.TextBlock; $g.FontFamily=New-Object Windows.Media.FontFamily($FontIc); $g.Text=[string][char]0xE768; $g.Margin='0,1,7,0'; $g.FontSize=11; $g.VerticalAlignment='Center'
    $x=New-Object Windows.Controls.TextBlock; $x.Text='Run'; [void]$sp.Children.Add($g); [void]$sp.Children.Add($x); $b.Content=$sp
    $b.Add_Click($RunClick); $slot.Content=$b
  }else{
    $tb=New-Object Windows.Controls.Primitives.ToggleButton; $tb.Style=$Win.FindResource('Sw'); $tb.IsChecked=$t.Want; $tb.Tag=$t
    $tb.Add_Click($TbClick); $slot.Content=$tb; $script:TbCache[$t.Id]=$tb
  }
  $c
}
function Get-Card($t){ if(-not $CardCache.ContainsKey($t.Id)){ $script:CardCache[$t.Id]=New-Card $t }; $CardCache[$t.Id] }
function Fill-Step($n){
  for($k=0;$k -lt $n -and $FillQ.Count -gt 0;$k++){
    $t=$FillQ.Dequeue(); $c=Get-Card $t
    if($TbCache.ContainsKey($t.Id) -and $TbCache[$t.Id].IsChecked -ne $t.Want){ $TbCache[$t.Id].IsChecked=$t.Want }
    [void]$List.Children.Add($c)
    $c.FindName('K').Visibility=$(if($Cat -eq 'All' -or $Cat -eq 'Essentials' -or $Search.Text.Trim()){'Visible'}else{'Collapsed'})
    if($FillN -lt 14){ Animate-In $c $FillN }
    else{ $c.BeginAnimation([System.Windows.UIElement]::OpacityProperty,$null); $c.Opacity=1; $c.RenderTransform.BeginAnimation([System.Windows.Media.TranslateTransform]::YProperty,$null); $c.RenderTransform.Y=0 }
    $script:FillN++
  }
  if($FillQ.Count -eq 0){ $FillT.Stop() }
}
function Warm-Step{
  $n=0; while($n -lt 4 -and $script:WarmI -lt $Vis.Count){ [void](Get-Card $Vis[$script:WarmI]); $script:WarmI++; $n++ }
  if($script:WarmI -ge $Vis.Count){ $WarmT.Stop() }
}
function Run-Action($t){
  try{
    if($t.Cat -eq 'Tools' -or $t.P[0] -like '#async*'){ Run-Async $t.Name ($t.P[0] -replace '^#async\s*',''); return }
    Say "Running: $($t.Name)..."; Flush; if($t.Cat -eq 'Debloat' -and $AutoRP){ Make-RP }; $ErrorActionPreference='Stop'
    $out=(Invoke-Expression $t.P[0] | Out-String).Trim()
    Wlog "ACTION OK $($t.Name)"; Say "Done: $($t.Name)"
    if($t.Cat -eq 'Backup' -and $out){ Show-Out $t.Name $out }
  }catch{ Wlog "ACTION FAIL $($t.Name): $($_.Exception.Message)"; Say "Failed: $($t.Name) - $($_.Exception.Message)" }
}
$CapPages=@('Privacy','Permissions','Debloat','Services','Tasks','Browsers','Shell','Visuals','System','Memory','Power','Network','Gaming','Input','Graphics','Audio','OldPC','NVIDIA','AMD','IntelCPU','AMDCPU','Apps')
$ShowAllPage=@{}
function Show-Page($cat){
  $script:Cat=$cat; $q=$Search.Text.Trim().ToLower(); $LiveCache.Active=($cat -eq 'CPU' -and -not $q); $LiveCache.Home=($cat -eq 'Home' -and -not $q); $MgrP.Visibility='Collapsed'; $StartP.Visibility='Collapsed'
  foreach($b in $Nav.Children){ if($b.DataContext -eq $cat){$b.Tag='1'}else{$b.Tag='0'} }
  Nav-Open $cat
  if($cat -eq 'CPU' -and -not $q){
    $SV.Visibility='Collapsed'; $HomeP.Visibility='Collapsed'; $CpuP.Visibility='Visible'; $PageTitle.Text='CPU'; $PageSub.Text='Core parking, frequency scaling and boost per power plan'
    Animate-In $CpuRoot 0; Cpu-Init; return
  }
  if($cat -eq 'Startup' -and -not $q){
    $SV.Visibility='Collapsed'; $HomeP.Visibility='Collapsed'; $CpuP.Visibility='Collapsed'; $StartP.Visibility='Visible'
    $PageTitle.Text='Startup'; $PageSub.Text='Everything that starts with Windows'; Su-Load $false; return
  }
  if(($cat -eq 'Processes' -or $cat -eq 'Booster') -and -not $q){
    $SV.Visibility='Collapsed'; $HomeP.Visibility='Collapsed'; $CpuP.Visibility='Collapsed'; $MgrP.Visibility='Visible'; if($cat -eq 'Booster'){ $BMgrAdd.Visibility='Visible'; $BBoostAll.Visibility='Visible'; $BRestoreAll.Visibility='Visible' }else{ $BMgrAdd.Visibility='Collapsed'; $BBoostAll.Visibility='Collapsed'; $BRestoreAll.Visibility='Collapsed' }
    if($cat -eq 'Booster'){ $PageTitle.Text='Game Booster'; $PageSub.Text='One click, maximum FPS' }else{ $PageTitle.Text=$cat }; if($cat -eq 'Startup'){ $PageSub.Text='Programs that launch with Windows' }elseif($cat -eq 'Processes'){ $PageSub.Text='Running processes' }
    Mgr-Load $cat; return
  }
  $CpuP.Visibility='Collapsed'
  if($cat -eq 'Home' -and -not $q){
    $SV.Visibility='Collapsed'; $CpuP.Visibility='Collapsed'; $HomeP.Visibility='Visible'; $PageTitle.Text='Home'; $PageSub.Text='System overview and quick actions'
    $i=0; foreach($e in @($HeroG,$StatsG,$CleanG,$HomeLow)){ Animate-In $e $i 110; $i++ }
    return
  }
  $HomeP.Visibility='Collapsed'; $SV.Visibility='Visible'
  $scope=$cat; if($q -or $cat -eq 'Home'){ $scope='All' }
  $items=@($Vis | Where-Object { ($scope -eq 'All' -or $_.Cat -eq $scope -or ($scope -eq 'Essentials' -and $_.Type -ne 'A' -and $EssNames -contains $_.Name)) -and (-not $q -or ($_.Name+' '+$_.Desc).ToLower().Contains($q)) })
  $more=0
  if(-not $q -and $CapPages -contains $scope -and $items.Count -gt 28 -and -not $script:ShowAllPage.ContainsKey($scope)){
    $idx=0; $items=@($items | ForEach-Object { $rk=1; if($EssNames -contains $_.Name){ $rk=0 }elseif($_.Name -like 'Advanced:*'){ $rk=2 }; [pscustomobject]@{T=$_;R=$rk;I=($idx++)} } | Sort-Object R,I | ForEach-Object { $_.T })
    $more=$items.Count-20; $items=@($items | Select-Object -First 20)
  }
  $FillT.Stop(); $List.Children.Clear(); $script:FillQ=New-Object System.Collections.Queue; $script:FillN=0
  if($more -gt 0){ $mb=New-Object Windows.Controls.Button; $mb.Style=$Win.FindResource('Btn'); $mb.Content="Showing the 20 most useful of $($items.Count+$more). Show all"; $mb.HorizontalAlignment='Left'; $mb.Margin='0,0,0,10'; $mb.Tag=$scope; $mb.Add_Click({ $script:ShowAllPage[$this.Tag]=$true; Show-Page $this.Tag }); [void]$List.Children.Add($mb) }
  foreach($t in $items){ $FillQ.Enqueue($t) }
  Fill-Step 14; if($FillQ.Count -gt 0){ $FillT.Start() }
  if($q){$PageTitle.Text='Search results'}elseif($scope -eq 'All'){$PageTitle.Text='All tweaks'}elseif($scope -eq 'OldPC'){$PageTitle.Text='Old PC Booster'}elseif($scope -eq 'Hub'){$PageTitle.Text='App Hub'}elseif($scope -eq 'AMD'){$PageTitle.Text='AMD GPU'}elseif($scope -eq 'IntelCPU'){$PageTitle.Text='Intel CPU'}elseif($scope -eq 'AMDCPU'){$PageTitle.Text='AMD CPU'}else{$PageTitle.Text=$cat}
  if(-not $q -and $CatLabel.ContainsKey($scope)){ $PageTitle.Text=$CatLabel[$scope] }
  $PageSub.Text="$($items.Count+$more) items"; if($scope -eq 'Essentials' -and -not $q){ $PageSub.Text='The tweaks with the biggest effect. Press Select all, then Apply. Everything here also lives on its own page.' }; if($scope -eq 'Turbo' -and -not $q){ $PageSub.Text='Extreme mode for gaming: power plan, services, priorities, RAM and GPU pushed to the limit. TURBO OFF restores everything, also after a restart.' }; if($scope -eq 'All' -and -not $q -and $SkipN -gt 0){ $PageSub.Text+=" ($SkipN more tweaks exist but are not present on this Windows)" }; if($scope -eq 'OldPC' -and -not $q -and $HwText){ $PageSub.Text=$HwText }; if($scope -eq 'Hub' -and -not $q){ $PageSub.Text="$($items.Count) apps. Installs with winget when a package exists, otherwise opens the official page" }; $SV.ScrollToTop()
  if(-not $q){ $vn=''; if($scope -eq 'NVIDIA' -and $GpuText -notmatch 'NVIDIA'){ $vn='No NVIDIA graphics card was detected on this PC, so these items do nothing here. ' }elseif($scope -eq 'AMD' -and $GpuText -notmatch 'AMD|Radeon|Advanced Micro'){ $vn='No AMD graphics card was detected on this PC, so these items do nothing here. ' }elseif($scope -eq 'IntelCPU' -and $CpuText -notmatch 'Intel'){ $vn='This PC does not have an Intel CPU, so these items do nothing here. ' }elseif($scope -eq 'AMDCPU' -and $CpuText -notmatch 'AMD|Ryzen|Athlon|Advanced Micro'){ $vn='This PC does not have an AMD CPU, so these items do nothing here. ' }; if($vn){ $PageSub.Text=$vn+$PageSub.Text } }
}
$CatColor=@{Home='#3b82f6';Essentials='#b0b0b0';All='#a0a0a0';Booster='#b0b0b0';Turbo='#b0b0b0';Gaming='#b0b0b0';Input='#c084fc';Apps='#b0b0b0';Graphics='#b0b0b0';NVIDIA='#84cc16';AMD='#f87171';CPU='#b0b0b0';IntelCPU='#38bdf8';AMDCPU='#f87171';Power='#b0b0b0';System='#f59e0b';Memory='#2dd4bf';Network='#60a5fa';Audio='#e879f9';OldPC='#b0b0b0';Visuals='#b0b0b0';Shell='#818cf8';Browsers='#38bdf8';Privacy='#34d399';Permissions='#4ade80';Debloat='#fb7185';Services='#94a3b8';Tasks='#a3e635';Cleanup='#2dd4bf';Startup='#fb923c';Processes='#b0b0b0';Tools='#b0b0b0';Hub='#b0b0b0';Backup='#60a5fa'}
$CatBrush=@{}
function Get-CatBrush($c){ if(-not $CatBrush.ContainsKey('x')){ $CatBrush['x']=(Brush '#a8a8a8') }; $CatBrush['x'] }
function Nav-Content($c,$n){
  $sp=New-Object Windows.Controls.StackPanel; $sp.Orientation='Horizontal'
  $g=New-Object Windows.Controls.TextBlock; $g.FontFamily=New-Object Windows.Media.FontFamily($FontIc); $g.Text=(Gly $c); $g.Foreground=(Get-CatBrush $c); $g.FontSize=14; $g.Width=26; $g.VerticalAlignment='Center'; if($GlyMap[$c] -is [string]){ $g.FontFamily=New-Object Windows.Media.FontFamily('Segoe UI'); $g.FontWeight='Bold'; $g.TextAlignment='Center' }
  $x=New-Object Windows.Controls.TextBlock; if($CatLabel.ContainsKey($c)){ $x.Text=$CatLabel[$c] }else{ $x.Text=$c }; $x.VerticalAlignment='Center'
  [void]$sp.Children.Add($g); [void]$sp.Children.Add($x)
  if($n){ $k=New-Object Windows.Controls.TextBlock; $k.Text="  $n"; $k.FontSize=10.5; $k.Foreground=(Brush '#666666'); $k.VerticalAlignment='Center'; [void]$sp.Children.Add($k) }
  $sp
}
function Nav-Header($text){ $h=New-Object Windows.Controls.TextBlock; $h.Text=([string][char]0x25B8)+' '+$text.ToUpper(); $h.FontSize=10.5; $h.FontWeight='SemiBold'; $h.Foreground=(Brush '#9a9a9a'); $h.Margin='10,12,0,4'; $h.Cursor='Hand'; $h.Uid='0|'+$text; $h }
$NavHdr=@{}; $NavBtns=@{}
function Nav-Toggle($h,$open){
  $name=([string]$h.Uid).Substring(2)
  foreach($b in @($script:NavBtns[$name])){ if($open){ $b.Visibility='Visible' }else{ $b.Visibility='Collapsed' } }
  if($open){ $h.Uid='1|'+$name; $h.Text=([string][char]0x25BE)+' '+$name.ToUpper() }else{ $h.Uid='0|'+$name; $h.Text=([string][char]0x25B8)+' '+$name.ToUpper() }
}
function Nav-Open($c){ $h=$script:NavHdr[$c]; if($h -and ([string]$h.Uid).StartsWith('0')){ Nav-Toggle $h $true } }
function Build-Nav{
  $Nav.Children.Clear()
  $groups=@(@('',@('Home','Essentials','All')),@('Gaming',@('Booster','Turbo','Presets','Gaming','Graphics','NVIDIA','AMD','Input','Apps')),@('CPU and System',@('CPU','IntelCPU','AMDCPU','Power','System','Memory','Network','Wifi','Audio','OldPC')),@('Windows',@('Visuals','Shell','Browsers')),@('Privacy and Cleanup',@('Privacy','Permissions','AppDebloat','Debloat','Services','Tasks','Cleanup')),@('Tools',@('Startup','Processes','Inspector','Tools','Hub','Backup')))
  $script:NavHdr=@{}; $script:NavBtns=@{}
  foreach($g in $groups){
    $h=$null; if($g[0]){ $h=Nav-Header $g[0]; [void]$Nav.Children.Add($h) }
    $btns=@()
    foreach($c in $g[1]){
      $n=''; if($c -eq 'All'){ $n=(All-Count) }
      $b=New-Object Windows.Controls.Button; $b.Style=$Win.FindResource('Nav'); $b.Content=(Nav-Content $c $n); $b.DataContext=$c; $b.Tag='0'
      $b.Add_Click({ Show-Page $this.DataContext }); [void]$Nav.Children.Add($b); $btns+=$b
      if($h){ $script:NavHdr[$c]=$h }
    }
    if($h){ $script:NavBtns[$g[0]]=@($btns); $h.Add_MouseLeftButtonUp({ Nav-Toggle $this ([string]$this.Uid).StartsWith('0') }); Nav-Toggle $h $false }
  }
}
function All-Count{ $tg=@($Vis | Where-Object { $_.Type -ne 'A' }); "$(@($tg | Where-Object { $_.Cur }).Count)/$($tg.Count)" }
function Refresh-NavCount{ foreach($b in $Nav.Children){ if($b.DataContext -eq 'All'){ $b.Content=(Nav-Content 'All' (All-Count)) } } }
function Apply-PresetNames($cats,$names){
  foreach($t in $Vis){ if($t.Type -ne 'A' -and ((($cats -contains $t.Cat) -and ($t.Name -notlike 'Security trade-off*') -and ($t.Name -notlike 'Advanced:*')) -or ($names -contains $t.Name))){ $t.Want=$true } }
  if($Cat -eq 'Home'){ Show-Page 'All' }else{ Show-Page $Cat }; Update-Pending
}
function Apply-Preset($cats){ foreach($t in $Vis){ if($t.Type -ne 'A' -and $cats -contains $t.Cat -and $t.Name -notlike 'Advanced:*' -and $t.Name -notlike 'Security trade-off*'){ $t.Want=$true } }; if($Cat -eq 'Home'){ Show-Page 'All' }else{ Show-Page $Cat }; Update-Pending }
function Do-ApplyAll($noAsk=$false,$only=$null){
  try{
    $todo=@($Vis | Where-Object { $_.Type -ne 'A' -and $_.Want -ne $_.Cur }); if($only){ $todo=@($todo | Where-Object { $only -contains $_ }) }
    if($todo.Count -eq 0){ Say 'Nothing to apply. Toggle some tweaks first.'; return }
    if($AutoRP){ $rpMsg='A restore point is created first.' }else{ $rpMsg='No restore point will be created (auto restore point is off).' }
    if(-not $noAsk){ $r=[Windows.MessageBox]::Show("Apply $($todo.Count) changes?`n$rpMsg Your original values are backed up so every tweak can be reverted.",'Obsidian Optimizer','YesNo','Question'); if($r -ne 'Yes'){ return } }
    Progress 0; if($AutoRP){ Say 'Creating restore point...'; Flush; Make-RP }
    $i=0; $ok=0; $skip=0; $bad=@()
    $NotAvail='(?i)unknown|unbekannt|not found|was not found|does not exist|not installed|not present|could not find|cannot find|nicht gefunden|once first'
    foreach($t in $todo){
      $i++; Say "($i/$($todo.Count)) $($t.Name)"; Progress ($i/$todo.Count); Flush
      try{
        if($t.Want){ Do-Apply $t }else{ Do-Revert $t }
        if($t.Type -eq 'T'){ Refresh-Task $t }
        $held=$true; $now=[bool]$t.Want
        if($t.Want -and ($t.Type -ne 'C' -or $t.P[2])){ $now=[bool](IsOn $t); $held=$now }
        if($held){ $t.Cur=$t.Want; Profile-Set $t.Id $t.Want; $ok++; Wlog "OK $($t.Id) -> $($t.Want)" }
        else{ $t.Cur=$false; $t.Want=$false; $bad+="$($t.Name): the change was written, but Windows does not report it as active. Another policy or tool may be overriding it."; Wlog "NOT HELD $($t.Id)" }
      }catch{
        $m=($_.Exception.Message -replace '\s+',' ').Trim(); $t.Want=$t.Cur
        if($m -match $NotAvail){ $skip++; Wlog "SKIP $($t.Id): $m" }else{ $bad+="$($t.Name): $m"; Wlog "FAIL $($t.Id): $m" }
      }
    }
    if($Cat -ne 'Home'){ Show-Page $Cat }; Update-Pending; Refresh-NavCount
    $msg="Finished: $ok applied"; if($skip){ $msg+=", $skip not available on this PC" }; if($bad.Count){ $msg+=", $($bad.Count) failed" }
    Say "$msg. Restart recommended."
    if($bad.Count){ Show-Out 'Some tweaks could not be applied' ("$($bad.Count) of $($todo.Count) tweaks failed. Reasons:`n`n"+($bad -join "`n`n")+"`n`nFull details are in log.txt (Home, Open log folder).") }
  }catch{ Say "Error: $($_.Exception.Message)"; Wlog "ERR $($_.Exception.Message)" }
}

# ---------------- Smart Scan (local rule based analysis)
$ScanRec=New-Object System.Collections.ArrayList; $ScanSeen=@{}
function Scan-Add($names,$reason){
  foreach($n in @($names)){
    foreach($t in @($Vis | Where-Object { $_.Name -eq $n -and $_.Type -ne 'A' })){
      if(-not $t.Cur -and $t.Name -notlike 'Advanced:*' -and $t.Name -notlike 'Security trade-off*' -and -not $script:ScanSeen.ContainsKey($t.Id)){ $script:ScanSeen[$t.Id]=$true; [void]$script:ScanRec.Add([pscustomobject]@{T=$t;Why=$reason}) }
    }
  }
}
function Scan-AddCat($cat,$reason,$skip){
  foreach($t in @($Vis | Where-Object { $_.Cat -eq $cat -and ($_.Type -eq 'R' -or $_.Type -eq 'C') })){ if(-not ($skip -and $skip -contains $t.Name)){ Scan-Add $t.Name $reason } }
}
function Scan-Info{
  $i=[ordered]@{}
  try{ $cs=Get-CimInstance Win32_ComputerSystem; $i.Model="$($cs.Manufacturer) $($cs.Model)" }catch{ $i.Model='unknown' }
  $i.Cpu=$CpuText; $i.Cores=$HwCores; $i.RamGB=$HwRamGB; $i.Gpu=$GpuText; $i.Disk=$HwDisk; $i.Build=$HwBuild
  try{ $i.Laptop=[bool](Get-CimInstance Win32_Battery -ErrorAction Stop) }catch{ $i.Laptop=$false }
  try{ $m=@(Get-CimInstance Win32_PhysicalMemory -ErrorAction Stop); $i.RamSpeed=[int](($m | Measure-Object ConfiguredClockSpeed -Maximum).Maximum); $i.RamRated=[int](($m | Measure-Object Speed -Maximum).Maximum); $i.RamSticks=$m.Count }catch{ $i.RamSpeed=0; $i.RamRated=0; $i.RamSticks=0 }
  try{ $d=Get-PSDrive -Name ($env:SystemDrive.TrimEnd(':')); $tot=$d.Used+$d.Free; $i.FreePct=[int](100*$d.Free/$tot); $i.FreeGB=[Math]::Round($d.Free/1GB,0) }catch{ $i.FreePct=100; $i.FreeGB=0 }
  try{ $i.UptimeDays=[Math]::Round(((Get-Date)-(Get-CimInstance Win32_OperatingSystem).LastBootUpTime).TotalDays,1) }catch{ $i.UptimeDays=0 }
  try{ $n=0; foreach($k in 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run','HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'){ $p=Get-ItemProperty $k -ErrorAction SilentlyContinue; if($p){ $n+=@($p.PSObject.Properties | Where-Object { $_.Name -notmatch '^PS' }).Count } }; $i.Startup=$n }catch{ $i.Startup=0 }
  try{ $pl=(powercfg /getactivescheme | Out-String); $i.Plan=(($pl -replace '^.*\(','') -replace '\).*$','').Trim() }catch{ $i.Plan='' }
  $i
}
function Smart-Scan{
  try{
    Say 'Smart Scan: reading your hardware...'; Progress 0.1; Flush
    $s=Scan-Info; Say 'Smart Scan: choosing tweaks...'; Progress 0.5; Flush
    $script:ScanRec=New-Object System.Collections.ArrayList; $script:ScanSeen=@{}; $find=@()
    $lap=[bool]$s.Laptop
    $base=@($EssNames)
    if($lap){ $base=@($base | Where-Object { @('Ultimate Performance plan','Processor minimum 100 percent','Disable PCIe link power saving','Disable USB selective suspend','Disable adapter power saving') -notcontains $_ }); $find+='Laptop detected: tweaks that raise battery drain (Ultimate Performance plan, no USB, PCIe or adapter power saving, CPU minimum 100 percent) were left out.' }
    Scan-Add $base 'one of the tweaks with the biggest effect on every PC'
    $disc=($s.Gpu -match 'GeForce|RTX|GTX|Radeon RX|Radeon Pro|Arc A')
    if($s.Gpu -match 'NVIDIA'){ Scan-AddCat 'NVIDIA' 'NVIDIA graphics card detected' }
    if($s.Gpu -match 'AMD|Radeon|Advanced Micro'){ Scan-AddCat 'AMD' 'AMD graphics card detected' }
    if(-not $lap){
      if($s.Cpu -match 'Intel'){ Scan-AddCat 'IntelCPU' 'Intel CPU detected, plugged-in power tweaks' }
      if($s.Cpu -match 'AMD|Ryzen'){ Scan-AddCat 'AMDCPU' 'AMD CPU detected, plugged-in power tweaks' }
    }
    if($disc){
      $skipG=@(); if($s.Gpu -notmatch 'RTX|RX [5-9]\d{3}|Arc A'){ $skipG+='Hardware GPU scheduling' }
      Scan-AddCat 'Gaming' 'dedicated graphics card found, gaming tweaks'; Scan-AddCat 'Graphics' 'dedicated graphics card found, graphics tweaks' $skipG; Scan-AddCat 'Input' 'dedicated graphics card found, input and latency tweaks'
    }else{ $find+='No dedicated graphics card found. Gaming tweaks are limited by the integrated graphics, use Game Booster on each game for the biggest gain.' }
    foreach($t in @($Vis | Where-Object { ($_.Type -eq 'R' -or $_.Type -eq 'C') -and $_.Name -like 'SSD:*' })){ Scan-Add $t.Name 'your system drive is an SSD' }
    foreach($t in @($Vis | Where-Object { ($_.Type -eq 'R' -or $_.Type -eq 'C') -and $_.Name -like 'HDD:*' })){ Scan-Add $t.Name 'your system drive is a hard disk' }
    if($s.RamGB -and $s.RamGB -le 8){ foreach($t in @($Vis | Where-Object { ($_.Type -eq 'R' -or $_.Type -eq 'C') -and $_.Name -like 'Low RAM:*' })){ Scan-Add $t.Name "only $($s.RamGB) GB of RAM" } }
    $old=(($s.RamGB -and $s.RamGB -le 4) -or ($s.Cores -and $s.Cores -le 2) -or ($s.Disk -eq 'HDD' -and $s.RamGB -le 8))
    if($old){ Scan-AddCat 'OldPC' 'older or weaker PC detected'; $find+='This looks like an older PC. The Old PC Booster page has more for you, and an SSD would be the biggest upgrade.' }
    if($s.Disk -eq 'HDD'){ $find+='Your system drive is a hard disk. An SSD makes Windows and games load several times faster, no tweak can match that.' }
    if($s.RamSpeed -gt 0 -and $s.RamRated -gt 0 -and $s.RamSpeed -lt $s.RamRated){ $find+="Your RAM is rated for $($s.RamRated) MHz but runs at $($s.RamSpeed) MHz. Turn on XMP or EXPO in the BIOS, this can raise FPS noticeably." }
    if($s.RamSticks -eq 1 -and $s.RamGB -ge 8){ $find+='Only one RAM stick found. Two sticks (dual channel) give more FPS in many games, especially on integrated graphics and Ryzen.' }
    if($s.FreePct -lt 15){ $find+="Your system drive has only $($s.FreeGB) GB ($($s.FreePct) percent) free. Run the Cleaner page, Windows slows down when the drive is nearly full." }
    if($s.UptimeDays -gt 7){ $find+="Your PC has not been restarted for $($s.UptimeDays) days. A restart clears memory leaks and finishes pending updates." }
    if($s.Startup -gt 12){ $find+="$($s.Startup) programs start with Windows. Open the Startup page and turn off what you do not need." }
    $find+='For gaming: use Turbo Mode and Game Booster right before you play.'
    $rec=@($script:ScanRec)
    Progress 1; Say "Smart Scan finished: $($rec.Count) tweaks recommended"
    $tp='Laptop'; if(-not $lap){ $tp='Desktop' }
    $rep=@('SMART SCAN REPORT','This scan follows fixed rules for your hardware. It runs only on this PC, nothing is sent anywhere, and it is not a cloud AI.','','YOUR PC',"Type: $tp ($($s.Model))","CPU: $($s.Cpu) ($($s.Cores) threads)","RAM: $($s.RamGB) GB, $($s.RamSticks) stick(s), $($s.RamSpeed) MHz","Graphics: $($s.Gpu)","System drive: $($s.Disk), $($s.FreeGB) GB free ($($s.FreePct) percent)","Windows build: $($s.Build), power plan: $($s.Plan)","Startup programs: $($s.Startup), uptime: $($s.UptimeDays) days",'','WHAT I FOUND')
    foreach($f in $find){ $rep+="- $f" }
    $rep+=''; $rep+="RECOMMENDED TWEAKS ($($rec.Count))"
    if($rec.Count){ foreach($r in $rec){ $pg=$r.T.Cat; if($CatLabel.ContainsKey($pg)){ $pg=$CatLabel[$pg] }; $rep+=("[{0}] {1} - {2}" -f $pg,$r.T.Name,$r.Why) } }else{ $rep+='Nothing to add, the tweaks that suit this PC are already applied.' }
    Show-Out 'Smart Scan' ($rep -join "`n")
    if($rec.Count){
      $a=[Windows.MessageBox]::Show("Apply the $($rec.Count) recommended tweaks now?`n`nA restore point is created first and every tweak can be undone later (Backup and Repair, Undo ALL tweaks).",'Smart Scan','YesNo','Question')
      if($a -eq 'Yes'){ $only=@(); foreach($r in $rec){ $r.T.Want=$true; $only+=$r.T }; Update-Pending; Do-ApplyAll $true $only }
    }
  }catch{ Say "Smart Scan error: $($_.Exception.Message)"; Wlog "SCAN ERR $($_.Exception.Message)" }
}
# ---------------- stats, VFX
function New-Stat($label,$glyph,$bar){
  $g=[Windows.Markup.XamlReader]::Parse($StatX)
  $g.FindName('Ic').Text=[string][char]$glyph; $g.FindName('Lb').Text=$label
  if(-not $bar){ $g.FindName('Trk').Visibility='Collapsed' }
  [void]$StatsG.Children.Add($g)
  [pscustomobject]@{Val=$g.FindName('Val');Sub=$g.FindName('Sub');Bar=$g.FindName('Bar')}
}
function Set-Bar($s,$frac){
  $frac=[Math]::Max(0,[Math]::Min(1,$frac)); $st=$s.Bar.RenderTransform
  $st.BeginAnimation([System.Windows.Media.ScaleTransform]::ScaleXProperty,(Anim $st.ScaleX $frac 450))
  if($frac -gt 0.85){ $s.Bar.Background=(Brush '#b0875a') }else{ $s.Bar.Background=(Brush '#3b82f6') }
}
function Tick-Stats{
  if($CpuP.Visibility -eq 'Visible'){ Cpu-Live; return }
  if($HomeP.Visibility -ne 'Visible'){ return }
  try{
    $cpu=[int][Math]::Round([Ob]::Cpu())
    $m=[Ob]::Mem(); $load=[int]$m[0]; $used=($m[1]-$m[2])/1024; $tot=$m[1]/1024
    $S_Cpu.Val.Text="$cpu%"; if($LiveCache.Temp -gt 0){ $S_Cpu.Sub.Text="Load, $($LiveCache.Temp) C" }else{ $S_Cpu.Sub.Text='Total load' }; Set-Bar $S_Cpu ($cpu/100)
    $S_Ram.Val.Text="$load%"; $S_Ram.Sub.Text=('{0:N1} of {1:N1} GB used' -f $used,$tot); Set-Bar $S_Ram ($load/100)
    $script:tickN++; if($tickN % 3 -eq 1){ $S_Proc.Val.Text=[string][Ob]::ProcCount(); $S_Proc.Sub.Text='Running now' }
    $up=(Get-Date)-$BootTime; $S_Up.Val.Text=('{0}d {1:00}:{2:00}' -f $up.Days,$up.Hours,$up.Minutes); $S_Up.Sub.Text='Since last boot'
    $S_Net.Val.Text=('{0:N1} MB/s' -f ($LiveCache.NetDown/1MB)); $S_Net.Sub.Text=('Up {0:N1} MB/s' -f ($LiveCache.NetUp/1MB))
    if($LiveCache.Gpu -ge 0){ $S_Gpu.Val.Text="$([int]$LiveCache.Gpu)%"; Set-Bar $S_Gpu ($LiveCache.Gpu/100); $gs=('{0:N1} GB VRAM' -f ($LiveCache.Vram/1GB)); if($LiveCache.GpuTemp -gt 0){ $gs+=", $($LiveCache.GpuTemp) C" }; $S_Gpu.Sub.Text=$gs }
    elseif($LiveCache.GpuErr){ $S_Gpu.Val.Text='n/a'; $S_Gpu.Sub.Text='No GPU data'; if(-not $script:GpuLogged){ $script:GpuLogged=$true; Wlog "GPU data unavailable: $($LiveCache.GpuErr)" } }
    else{ $S_Gpu.Val.Text='...'; $S_Gpu.Sub.Text='Reading' }
  }catch{}
}
function Make-Stars{
  $rnd=New-Object Random
  for($i=0;$i -lt 14;$i++){
    $sz=$rnd.NextDouble()*1.8+0.8
    $e=New-Object Windows.Shapes.Ellipse; $e.Width=$sz; $e.Height=$sz; $e.Fill=(Brush '#c8d2e4'); $e.Opacity=0.1
    [Windows.Controls.Canvas]::SetLeft($e,$rnd.NextDouble()*880); [Windows.Controls.Canvas]::SetTop($e,$rnd.NextDouble()*560)
    [void]$Stars.Children.Add($e)
    $a=Loop (Anim 0.08 (0.35+$rnd.NextDouble()*0.5) (1400+$rnd.Next(2600)) ($rnd.Next(2000)) 'io') $true
    $e.BeginAnimation([System.Windows.UIElement]::OpacityProperty,$a)
  }
}
function Shoot{
  if($HomeP.Visibility -ne 'Visible'){ return }
  $r=New-Object Windows.Shapes.Rectangle; $r.Width=80; $r.Height=1.5; $r.RadiusX=1; $r.RadiusY=1; $r.Opacity=0
  $g=New-Object Windows.Media.LinearGradientBrush; $g.StartPoint=(New-Object Windows.Point(0,0)); $g.EndPoint=(New-Object Windows.Point(1,0))
  [void]$g.GradientStops.Add((New-Object Windows.Media.GradientStop([Windows.Media.Color]::FromArgb(0,255,255,255),0)))
  [void]$g.GradientStops.Add((New-Object Windows.Media.GradientStop([Windows.Media.Color]::FromArgb(235,225,232,245),1)))
  $r.Fill=$g
  $tg=New-Object Windows.Media.TransformGroup; $rot=New-Object Windows.Media.RotateTransform(25); $tr=New-Object Windows.Media.TranslateTransform
  [void]$tg.Children.Add($rot); [void]$tg.Children.Add($tr); $r.RenderTransform=$tg
  $rnd=New-Object Random
  [Windows.Controls.Canvas]::SetLeft($r,40+$rnd.NextDouble()*480); [Windows.Controls.Canvas]::SetTop($r,$rnd.NextDouble()*180)
  [void]$Stars.Children.Add($r)
  $tr.BeginAnimation([System.Windows.Media.TranslateTransform]::XProperty,(Anim 0 340 1000 0 'l'))
  $tr.BeginAnimation([System.Windows.Media.TranslateTransform]::YProperty,(Anim 0 158 1000 0 'l'))
  $o=Anim 0 0.9 500 0 'l'; $o.AutoReverse=$true
  $o.Add_Completed({ [void]$Stars.Children.Remove($r) }.GetNewClosure())
  $r.BeginAnimation([System.Windows.UIElement]::OpacityProperty,$o)
}
function Make-Rings{
  $Halo.BeginAnimation([System.Windows.UIElement]::OpacityProperty,(Loop (Anim 0.35 0.8 3000 0 'io') $true))
  $LogoBig.RenderTransform.BeginAnimation([System.Windows.Media.TranslateTransform]::YProperty,(Loop (Anim -4 4 3600 0 'io') $true))
  $CleanGlow.BeginAnimation([System.Windows.UIElement]::OpacityProperty,(Loop (Anim 0.4 0.9 2600 0 'io') $true))
}
function Spin($on){
  $rt=$CleanIc.RenderTransform
  if($on){ $rt.BeginAnimation([System.Windows.Media.RotateTransform]::AngleProperty,(Loop (Anim 0 360 1100 0 'l'))); $CleanT.Text='CLEANING...' }
  else{ $rt.BeginAnimation([System.Windows.Media.RotateTransform]::AngleProperty,$null); $rt.Angle=0; $CleanT.Text='RAM AND CPU CLEANER' }
}

# ---------------- RAM and CPU cleaner
function Scan-Clean($deep){
  $sid=(Get-Process -Id $PID).SessionId
  $info=@{}; foreach($c in (Get-CimInstance Win32_Process)){ $info[[int]$c.ProcessId]=$c }
  $active=@{}; $minimized=@{}; $full=@{}
  foreach($w in [Ob]::Windows()){
    if(-not $w.Top -or -not $w.Visible -or $w.Cloaked){ continue }
    if($w.Iconic){ $minimized[[int]$w.Pid]=1 }else{ $active[[int]$w.Pid]=1; if($w.Full){ $full[[int]$w.Pid]=1 } }
  }
  foreach($k in @($minimized.Keys)){ if($active.ContainsKey($k)){ $minimized.Remove($k) } }
  function Chain($id){ $r=@(); $x=[int]$id; for($i=0;$i -lt 14;$i++){ if(-not $info.ContainsKey($x)){break}; $x=[int]$info[$x].ParentProcessId; if($x -le 0 -or $r -contains $x){break}; $r+=$x }; $r }
  function PName($id){ if($info.ContainsKey([int]$id)){ [IO.Path]::GetFileNameWithoutExtension($info[[int]$id].Name) }else{ '' } }
  $prot=@{}; $protExe=@{}; $guard=@{}; $fullNames=@()
  foreach($id in (@($PID)+(Chain $PID))){ $prot[[int]$id]=1 }
  $fg=[Ob]::FgPid(); if($fg -gt 0){ $active[[int]$fg]=1 }
  foreach($id in @($active.Keys)){
    if((PName $id) -match $ShellRx){ continue }
    $guard[[int]$id]=1; $prot[[int]$id]=1; $e=$info[[int]$id].ExecutablePath; if($e){ $protExe[$e]=1 }
  }
  foreach($id in @($full.Keys)){
    $n=PName $id; if($n -match $ShellRx){ continue }
    $fullNames+=$n; $guard[[int]$id]=1; $prot[[int]$id]=1
    foreach($a in (Chain $id)){ if((PName $a) -notmatch $ShellRx){ $prot[[int]$a]=1 } }
    $e=$info[[int]$id].ExecutablePath; if($e){ $protExe[$e]=1 }
  }
  $fullNames=@($fullNames | Select-Object -Unique)
  $cands=@()
  foreach($id in @($info.Keys)){
    $c=$info[$id]; if([int]$c.SessionId -ne $sid){ continue }
    $e=$c.ExecutablePath; if(-not $e){ continue }
    if($e.StartsWith($env:SystemRoot,[StringComparison]::OrdinalIgnoreCase)){ continue }
    $n=[IO.Path]::GetFileNameWithoutExtension($c.Name)
    if($prot.ContainsKey($id) -or $protExe.ContainsKey($e) -or $n -match $ProtRx){ continue }
    $skip=$false; foreach($a in (Chain $id)){ if($guard.ContainsKey([int]$a)){ $skip=$true; break } }; if($skip){ continue }
    $mb=[Math]::Round([double]$c.WorkingSetSize/1MB,0)
    if($minimized.ContainsKey($id)){ $kind='Minimized' }
    elseif($active.ContainsKey($id)){ continue }
    elseif($n -match $UpdRx){ $kind='Updater' }
    elseif($deep -and $fullNames.Count -eq 0){ $kind='Hidden' }
    else{ continue }
    $cands+=[pscustomobject]@{Pid=$id;Name=$n;MB=$mb;Kind=$kind}
  }
  [pscustomobject]@{Cands=$cands;Full=$fullNames}
}
function Do-Clean{
  $deep=[bool]$DeepTg.IsChecked
  try{
    $BClean.IsEnabled=$false; Spin $true; Progress 0.05; Say 'Scanning running apps...'; Flush
    $r=Scan-Clean $deep; $c=@($r.Cands)
    $mem0=[Ob]::Mem(); $cpu0=[int][Math]::Round([Ob]::CpuSample(400))
    $lines=@()
    foreach($g in ($c | Group-Object Kind)){
      $names=($g.Group | Group-Object Name | Sort-Object Count -Descending | Select-Object -First 8 | ForEach-Object { if($_.Count -gt 1){ "$($_.Name) x$($_.Count)" }else{ $_.Name } }) -join ', '
      $lines+="$($g.Name) ($($g.Count)): $names"
    }
    $fs=''; if($r.Full.Count){ $fs="`n`nFullscreen app protected: "+($r.Full -join ', ')+'. Hidden tray apps are skipped while it runs.' }
    if($c.Count){ $tot=($c | Measure-Object MB -Sum).Sum; $msg="Close $($c.Count) background processes (about $tot MB)?`n`n"+($lines -join "`n")+$fs+"`n`nApps are asked to close normally first. Unsaved work in them may be lost." }
    else{ $msg="No closable background apps found. Only memory will be trimmed.$fs" }
    if([Windows.MessageBox]::Show($msg,'RAM and CPU Cleaner','YesNo','Question') -ne 'Yes'){ Say 'Cleaner cancelled.'; Progress 0; return }
    $closed=0; $kept=0; $mins=@($c | Where-Object Kind -eq 'Minimized')
    foreach($m in $mins){ $p=Get-Process -Id $m.Pid -ErrorAction SilentlyContinue; if($p){ try{ [void]$p.CloseMainWindow() }catch{} } }
    if($mins.Count){ Say 'Asking minimized apps to close...'; for($k=0;$k -lt 25;$k++){ Start-Sleep -Milliseconds 120; Progress (0.1+$k/25*0.4); Flush } }
    $vis=@{}; foreach($w in [Ob]::Windows()){ if($w.Top -and $w.Visible -and -not $w.Cloaked){ $vis[[int]$w.Pid]=1 } }
    foreach($m in $mins){
      if(-not (Get-Process -Id $m.Pid -ErrorAction SilentlyContinue)){ $closed++; continue }
      if($vis.ContainsKey([int]$m.Pid)){ $kept++ }else{ Stop-Process -Id $m.Pid -Force -ErrorAction SilentlyContinue; $closed++ }
    }
    $others=@($c | Where-Object Kind -ne 'Minimized'); $j=0
    foreach($o in $others){ $j++; Say "Closing $($o.Name)..."; Progress (0.5+$j/[Math]::Max(1,$others.Count)*0.3); Flush
      try{ Stop-Process -Id $o.Pid -Force -ErrorAction Stop; $closed++ }catch{} }
    Say 'Freeing RAM...'; Progress 0.88; Flush
    [void][Ob]::MemCmd(2); Start-Sleep -Milliseconds 400; [void][Ob]::MemCmd(4); Start-Sleep -Milliseconds 700
    $mem1=[Ob]::Mem(); $freed=[Math]::Max(0,[Math]::Round($mem1[2]-$mem0[2]))
    $cpu1=[int][Math]::Round([Ob]::CpuSample(600))
    Progress 1
    $res="Done. Closed $closed of $($c.Count) processes and freed about $freed MB of RAM.`nRAM load $([int]$mem0[0])% to $([int]$mem1[0])%   CPU $cpu0% to $cpu1%"
    if($kept){ $res+="`n$kept apps stayed open because they asked to save or did not close." }
    if($r.Full.Count){ $res+="`nProtected fullscreen: "+($r.Full -join ', ') }
    $ResultT.Text=$res; $ResultT.BeginAnimation([System.Windows.UIElement]::OpacityProperty,(Anim 0 1 500)); Say 'Cleaner finished.'; Wlog "CLEAN $res"
  }catch{ Say "Cleaner error: $($_.Exception.Message)"; Wlog "CLEAN ERR $($_.Exception.Message)" }
  finally{ $BClean.IsEnabled=$true; Spin $false }
}
function Patch-LnkAdmin($lnk){
  try{ $b=[IO.File]::ReadAllBytes($lnk); if(($b[0x15] -band 0x20) -eq 0){ $b[0x15]=($b[0x15] -bor 0x20); [IO.File]::WriteAllBytes($lnk,$b) } }
  catch{ Wlog "Shortcut admin flag: $($_.Exception.Message)" }
}
function Ensure-Shortcut{
  try{
    $ico="$AppDir\obsidian.ico"; if(-not (Test-Path $ico)){ [IO.File]::WriteAllBytes($ico,[Convert]::FromBase64String($IcoB64)) }
    $flag="$AppDir\shortcut.flag"; $bat=$env:OBS_BAT
    $lnk=Join-Path ([Environment]::GetFolderPath('Desktop')) 'Obsidian Optimizer.lnk'
    if(Test-Path $lnk){ Patch-LnkAdmin $lnk; if(-not (Test-Path $flag)){ Set-Content $flag 'exists' }; return }
    if((Test-Path $flag) -or -not $bat){ return }
    $a=[Windows.MessageBox]::Show("Create a desktop shortcut with the Saturn icon?`n(A .bat file cannot carry an icon itself, so the shortcut is how you get it. It is set to always run as administrator.)",'Obsidian Optimizer','YesNo','Question')
    Set-Content $flag "$a"
    if($a -eq 'Yes'){ $ws=New-Object -ComObject WScript.Shell; $sc=$ws.CreateShortcut($lnk); $sc.TargetPath=$bat; $sc.WorkingDirectory=(Split-Path $bat); $sc.IconLocation="$ico,0"; $sc.WindowStyle=7; $sc.Description='Obsidian Optimizer'; $sc.Save(); Patch-LnkAdmin $lnk }
  }catch{ Wlog "Shortcut: $($_.Exception.Message)" }
}

# ---------------- CPU power-plan control (real powercfg)
$SubProc='54533251-82be-4824-96c1-47b60b740d00'
$CpuSet=@{Park='0cc5b647-c1df-4637-891a-dec35c318583';Cores='ea062031-0e34-4ff1-9b6d-eb1059334028';Freq='893dee8e-2bef-41e0-89c6-b55d0929964c';Max='bc5038f7-23e0-4960-96da-33abaf5935ec';Boost='be337238-0d82-4146-a960-4f3749d470c7';Epp='36687f9e-e3a5-4dbf-b1dc-15eb381c6863';Idle='5d76a2ca-e8c0-402f-a133-2158492d58ad';Cool='94d3a615-a899-4ac5-ae2b-e4d8f634367f'}
$CpuUI=$null; $CpuPlans=@(); $CpuBusy=$false; $CoreCells=@(); $CpuInfoDone=$false; $MaxMHz=0
$CpuBasicX=@'
<Grid xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml">
 <Border Margin="0,9,0,0" CornerRadius="10" BorderBrush="#2d2d2d" BorderThickness="1" Padding="18,24,18,14">
  <StackPanel>
   <Grid Margin="0,0,0,14"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
    <TextBlock Text="Parking" Foreground="#d4d4d8" FontSize="12.5" VerticalAlignment="Center"/>
    <StackPanel Grid.Column="1" Orientation="Horizontal" Margin="0,0,16,0"><RadioButton x:Name="PkOn" Content="On"/><RadioButton x:Name="PkOff" Content="Off"/></StackPanel>
    <TextBox x:Name="PkV" Grid.Column="2" Width="52"/><TextBlock Grid.Column="3" Text="%" Foreground="#9a9a9a" Margin="6,0,0,0" VerticalAlignment="Center"/></Grid>
   <Grid><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
    <TextBlock Text="Freq Scaling" Foreground="#d4d4d8" FontSize="12.5" VerticalAlignment="Center"/>
    <StackPanel Grid.Column="1" Orientation="Horizontal" Margin="0,0,16,0"><RadioButton x:Name="FqOn" Content="On"/><RadioButton x:Name="FqOff" Content="Off"/></StackPanel>
    <TextBox x:Name="FqV" Grid.Column="2" Width="52"/><TextBlock Grid.Column="3" Text="%" Foreground="#9a9a9a" Margin="6,0,0,0" VerticalAlignment="Center"/></Grid>
  </StackPanel></Border>
 <TextBlock x:Name="Ttl" Background="#0f0f0f" Foreground="#d0d0d0" FontSize="12.5" Margin="16,0,0,0" Padding="6,0" HorizontalAlignment="Left" VerticalAlignment="Top"/>
</Grid>
'@
$CoreX=@'
<Border xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" CornerRadius="8" Background="#16171a" BorderBrush="#2d2d2d" BorderThickness="1" Padding="10,8" Margin="0,0,8,8">
 <StackPanel>
  <Grid><TextBlock x:Name="Nm" Foreground="#9a9a9a" FontSize="11"/><TextBlock x:Name="Ld" HorizontalAlignment="Right" Foreground="#eceff4" FontSize="11.5" FontWeight="SemiBold"/></Grid>
  <Border Height="4" CornerRadius="2" Background="#1c1c1c" Margin="0,6,0,6"><Border x:Name="Bar" CornerRadius="2" Background="#3b82f6" RenderTransformOrigin="0,0.5"><Border.RenderTransform><ScaleTransform ScaleX="0"/></Border.RenderTransform></Border></Border>
  <Grid><TextBlock x:Name="Fr" Foreground="#7a7a7a" FontSize="10.5"/><TextBlock x:Name="Pk" HorizontalAlignment="Right" FontSize="10.5"/></Grid>
 </StackPanel>
</Border>
'@
function CpuMsg($m){ $CpuStat.Text=$m; Say $m }
function ClampPct($txt,$def){ $n=0; if([int]::TryParse("$txt",[ref]$n)){ [Math]::Max(0,[Math]::Min(100,$n)) }else{ $def } }
function Pcfg($a){ $ErrorActionPreference='Continue'; $out=(& powercfg.exe @a 2>&1 | Out-String); [pscustomobject]@{Code=$LASTEXITCODE;Out=$out} }
function Cpu-Plans{
  $list=@(); $r=Pcfg @('/list')
  foreach($ln in ($r.Out -split "`r?`n")){
    $m=[regex]::Match($ln,'([0-9a-fA-F]{8}(?:-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12})\s+\((.*)\)\s*(\*)?\s*$')
    if($m.Success){ $list+=[pscustomobject]@{Guid=$m.Groups[1].Value;Name=$m.Groups[2].Value;Active=$m.Groups[3].Success} }
  }
  $list
}
function Cpu-Get($guid,$setGuid){
  $r=Pcfg @('/query',$guid,$SubProc,$setGuid); $m=[regex]::Matches($r.Out,'0x[0-9a-fA-F]{8}')
  if($r.Code -ne 0 -or $m.Count -lt 2){ return $null }
  [pscustomobject]@{AC=[Convert]::ToInt32($m[$m.Count-2].Value.Substring(2),16);DC=[Convert]::ToInt32($m[$m.Count-1].Value.Substring(2),16)}
}
function Cpu-Set($guid,$setGuid,$side,$val,$sub=$null){
  if(-not $sub){ $sub=$SubProc }
  if($side -eq 'AC'){ $f='/setacvalueindex' }else{ $f='/setdcvalueindex' }
  (Pcfg @($f,$guid,$sub,$setGuid,[string]$val)).Code -eq 0
}
function Cpu-Sel{ $i=$PlanBox.SelectedIndex; if($i -lt 0 -or $i -ge @($CpuPlans).Count){ $null }else{ @($CpuPlans)[$i] } }
function Set-Pair($on,$off,$tb,$v){
  if(-not $on.IsEnabled){ return }
  if($v -ge 100){ $off.IsChecked=$true; $tb.Text='100'; $tb.IsEnabled=$false }else{ $on.IsChecked=$true; $tb.Text="$v"; $tb.IsEnabled=$true }
}
function Fill-Pair($on,$off,$tb,$v,$side){
  if($null -eq $v){ $on.IsEnabled=$false; $off.IsEnabled=$false; $tb.IsEnabled=$false; $tb.Text='n/a'; $on.IsChecked=$false; $off.IsChecked=$false; return }
  $on.IsEnabled=$true; $off.IsEnabled=$true; Set-Pair $on $off $tb ([int]$v.$side)
}
function Fill-Box($tb,$v,$side){ if($null -eq $v){ $tb.IsEnabled=$false; $tb.Text='n/a' }else{ $tb.IsEnabled=$true; $tb.Text=[string]$v.$side } }
function Fill-Combo($cb,$v,$side){
  if($null -eq $v){ $cb.IsEnabled=$false; $cb.SelectedIndex=-1; return }
  $cb.IsEnabled=$true; $i=[int]$v.$side; if($i -ge 0 -and $i -lt $cb.Items.Count){ $cb.SelectedIndex=$i }else{ $cb.SelectedIndex=-1 }
}
function New-CpuGroups{
  $res=@{}
  foreach($side in 'AC','DC'){
    $b=[Windows.Markup.XamlReader]::Parse($CpuBasicX); $ui=@{}
    foreach($n in 'Ttl','PkOn','PkOff','PkV','FqOn','FqOff','FqV'){ $ui[$n]=$b.FindName($n) }
    foreach($n in 'PkOn','PkOff','FqOn','FqOff'){ $ui[$n].Style=$Win.FindResource('Rb') }
    foreach($n in 'PkV','FqV'){ $ui[$n].Style=$Win.FindResource('Tb'); $ui[$n].Add_PreviewTextInput({ if($_.Text -notmatch '^\d+$'){ $_.Handled=$true } }) }
    if($side -eq 'AC'){ $ui.Ttl.Text='Plugged In (AC)'; $CpuAcHost.Content=$b }
    else{ $ui.Ttl.Text='On Battery (DC)'; $CpuDcHost.Content=$b }
    $ui.PkOff.Add_Checked({ if(-not $CpuBusy){ $ui.PkV.Text='100'; $ui.PkV.IsEnabled=$false } }.GetNewClosure())
    $ui.PkOn.Add_Checked({ if(-not $CpuBusy){ $ui.PkV.IsEnabled=$true; if($ui.PkV.Text -eq '100'){ $ui.PkV.Text='10' } } }.GetNewClosure())
    $ui.FqOff.Add_Checked({ if(-not $CpuBusy){ $ui.FqV.Text='100'; $ui.FqV.IsEnabled=$false } }.GetNewClosure())
    $ui.FqOn.Add_Checked({ if(-not $CpuBusy){ $ui.FqV.IsEnabled=$true; if($ui.FqV.Text -eq '100'){ $ui.FqV.Text='5' } } }.GetNewClosure())
    $res[$side]=$ui
  }
  $res
}
function Cpu-Load{
  $pl=Cpu-Sel; if(-not $pl){ return }
  $script:CpuBusy=$true
  try{
    $CpuTitle.Text="CPU Settings for Power Profile: $($pl.Name)"
    $vals=@{}; foreach($k in 'Park','Freq'){ $vals[$k]=Cpu-Get $pl.Guid $CpuSet[$k] }
    foreach($side in 'AC','DC'){
      $ui=$CpuUI[$side]
      Fill-Pair $ui.PkOn $ui.PkOff $ui.PkV $vals.Park $side
      Fill-Pair $ui.FqOn $ui.FqOff $ui.FqV $vals.Freq $side
    }
    try{ Cpu-AdvLoad $pl }catch{ Wlog "CPU adv load: $($_.Exception.Message)" }
  }finally{ $script:CpuBusy=$false }
}
function Cpu-Refresh($keepGuid){
  $script:CpuBusy=$true
  try{
    $script:CpuPlans=@(Cpu-Plans); $PlanBox.Items.Clear(); $sel=-1; $i=0
    foreach($p in $CpuPlans){
      $label=$p.Name; if($p.Active){ $label+='  (active)'; if(-not $keepGuid){ $sel=$i } }
      if($keepGuid -and $p.Guid -eq $keepGuid){ $sel=$i }
      [void]$PlanBox.Items.Add($label); $i++
    }
    if($sel -lt 0 -and $PlanBox.Items.Count -gt 0){ $sel=0 }
    $PlanBox.SelectedIndex=$sel
  }finally{ $script:CpuBusy=$false }
}
function Cpu-Info{
  if($CpuInfoDone){ return }
  try{
    $p=@(Get-CimInstance Win32_Processor); $name=(($p[0].Name -replace '\s+',' ')).Trim()
    $cores=($p | Measure-Object NumberOfCores -Sum).Sum; $thr=($p | Measure-Object NumberOfLogicalProcessors -Sum).Sum
    $script:MaxMHz=[int]$p[0].MaxClockSpeed
    $CpuInfo.Text="$name   |   $cores cores / $thr threads   |   max $([Math]::Round($MaxMHz/1000,2)) GHz"; $script:CpuInfoDone=$true
  }catch{}
}
# ---------------- advanced CPU and power controls
$CpuSubs=@{P='54533251-82be-4824-96c1-47b60b740d00';U='2a737441-1930-4402-8d77-b2bebba308a3';E='501a4d13-42af-4429-9fd1-a8218c268e20';D='0012ee47-9041-4b5d-9b77-535fba8b1442';S='238c9fa8-0aad-41ed-83f4-97be242c8f20';V='7516b95f-f776-4464-8c53-06167f40cc99';W='19cbb8fa-5279-450e-9fac-8a3d5fedd0c1';G='5fb4938d-1ee8-4b0f-9a3c-5036b0ab995c'}
$OptPol=@(@(0,'Ideal core'),@(1,'Single core'),@(2,'Rocket (all)'))
$OptSched=@(@(0,'All processors'),@(1,'Performance cores only'),@(2,'Prefer performance cores'),@(3,'Efficiency cores only'),@(4,'Prefer efficiency cores'))
$OptOff=@(@(0,'Off'),@(1,'On'))
$CpuRows=@(
 @{G='Boost and clock speed';K='max';L='Maximum processor state %';S='P';U='bc5038f7-23e0-4960-96da-33abaf5935ec';T='N';Min=5;Max=100},
 @{G='Boost and clock speed';K='boost';L='Boost mode';S='P';U='be337238-0d82-4146-a960-4f3749d470c7';T='E';O=@(@(0,'Disabled'),@(1,'Enabled'),@(2,'Aggressive'),@(3,'Efficient enabled'),@(4,'Efficient aggressive'),@(5,'Aggressive guaranteed'),@(6,'Efficient aggr. guaranteed'))},
 @{G='Boost and clock speed';K='boostpol';L='Boost policy %';S='P';U='45bcc044-d885-43e2-8605-ee0ec6e96b59';T='N';Min=0;Max=100},
 @{G='Boost and clock speed';K='epp';L='Energy preference (0 = fastest)';S='P';U='36687f9e-e3a5-4dbf-b1dc-15eb381c6863';T='N';Min=0;Max=100},
 @{G='Boost and clock speed';K='epp1';L='Energy preference, efficiency cores';S='P';U='36687f9e-e3a5-4dbf-b1dc-15eb381c6864';T='N';Min=0;Max=100},
 @{G='Boost and clock speed';K='auto';L='Autonomous frequency control';S='P';U='8baa4a8a-14c6-4451-8e8b-14bdbd197537';T='E';O=$OptOff},
 @{G='Boost and clock speed';K='autowin';L='Autonomous window (microseconds)';S='P';U='cfeda3d0-7697-4566-a922-a9086cd49dfa';T='N';Min=0;Max=1270000},
 @{G='Core parking';K='maxcores';L='Maximum unparked cores %';S='P';U='ea062031-0e34-4ff1-9b6d-eb1059334028';T='N';Min=0;Max=100},
 @{G='Core parking';K='parkinc';L='Unpark time (ms)';S='P';U='2ddd5a84-5a71-437e-912a-db0b8c788732';T='N';Min=1;Max=100},
 @{G='Core parking';K='parkdec';L='Park time (ms)';S='P';U='dfd10d17-d5eb-45dd-877a-9a34ddd15c82';T='N';Min=1;Max=100},
 @{G='Core parking';K='parkincpol';L='Unpark policy';S='P';U='c7be0679-2817-4d69-9d02-519a537ed0c6';T='E';O=$OptPol},
 @{G='Core parking';K='parkdecpol';L='Park policy';S='P';U='71021b41-c749-4d21-be74-a00f335d582b';T='E';O=$OptPol},
 @{G='Core parking';K='overutil';L='Overutilization threshold %';S='P';U='943c8cb6-6f93-4227-ad87-e9a3feec08d1';T='N';Min=0;Max=100},
 @{G='Core parking';K='headroom';L='Headroom threshold %';S='P';U='f735a673-2066-4f80-a0c5-ddee0cf1bf5d';T='N';Min=0;Max=100},
 @{G='Core parking';K='concur';L='Concurrency threshold %';S='P';U='2430ab6f-a520-44a2-9601-f7f23b5134b1';T='N';Min=0;Max=100},
 @{G='Core parking';K='distrib';L='Spread load over cores';S='P';U='4bdaf4e9-d103-46d7-a5f0-6280121616ef';T='E';O=$OptOff},
 @{G='Clock response';K='check';L='Check interval (ms)';S='P';U='4d2b0152-7d5c-498b-88e2-34345392a2c5';T='N';Min=1;Max=5000},
 @{G='Clock response';K='incpol';L='Clock increase policy';S='P';U='465e1f50-b610-473a-ab58-00d1077dc418';T='E';O=$OptPol},
 @{G='Clock response';K='decpol';L='Clock decrease policy';S='P';U='40fbefc7-2e9d-4d25-a185-0cfd8574bac6';T='E';O=$OptPol},
 @{G='Clock response';K='incthr';L='Increase threshold %';S='P';U='06cadf0e-64ed-448a-8927-ce7bf90eb35d';T='N';Min=0;Max=100},
 @{G='Clock response';K='decthr';L='Decrease threshold %';S='P';U='12a0ab44-fe28-4fa9-b3bd-4b64f44960a6';T='N';Min=0;Max=100},
 @{G='Clock response';K='inctime';L='Increase time (intervals)';S='P';U='984cf492-3bed-4488-a8f9-4286c97bf5aa';T='N';Min=1;Max=100},
 @{G='Clock response';K='dectime';L='Decrease time (intervals)';S='P';U='d8edeb9b-95cf-4f95-a73c-b061973693c8';T='N';Min=1;Max=100},
 @{G='Idle and cooling';K='idle';L='Never enter idle states';S='P';U='5d76a2ca-e8c0-402f-a133-2158492d58ad';T='E';O=$OptOff},
 @{G='Idle and cooling';K='idleprom';L='Idle promote threshold %';S='P';U='7b224883-b3cc-4d79-819f-8374152cbe7c';T='N';Min=0;Max=100},
 @{G='Idle and cooling';K='idledem';L='Idle demote threshold %';S='P';U='4b92d758-5a24-4851-a470-815d78aee119';T='N';Min=0;Max=100},
 @{G='Idle and cooling';K='cool';L='Cooling policy';S='P';U='94d3a615-a899-4ac5-ae2b-e4d8f634367f';T='E';O=@(@(0,'Passive'),@(1,'Active'))},
 @{G='Hybrid CPUs (12th gen and newer)';K='sched';L='Thread scheduling policy';S='P';U='93b8b6dc-0698-4d1c-9ee4-0644e900c85d';T='E';O=$OptSched},
 @{G='Hybrid CPUs (12th gen and newer)';K='short';L='Short thread scheduling policy';S='P';U='bae08b81-2d5e-4688-ad6a-13243356654b';T='E';O=$OptSched},
 @{G='Power saving off';K='usb';L='USB selective suspend';S='U';U='48e6b7a6-50f5-4782-a5d4-53bb8f07e226';T='E';O=@(@(0,'Disabled'),@(1,'Enabled'))},
 @{G='Power saving off';K='usb3';L='USB 3 link power';S='U';U='d4e98f31-5ffe-4ce1-be31-1b38b384c009';T='E';O=@(@(0,'Off'),@(1,'Moderate'),@(2,'Maximum saving'))},
 @{G='Power saving off';K='pcie';L='PCI Express link state';S='E';U='ee12f906-d277-404b-b6da-e5fa1a576df5';T='E';O=@(@(0,'Off'),@(1,'Moderate'),@(2,'Maximum saving'))},
 @{G='Power saving off';K='disk';L='Disk off after (seconds, 0 never)';S='D';U='6738e2c4-e8a5-4a42-b16a-e040e769756e';T='N';Min=0;Max=99999},
 @{G='Power saving off';K='sleep';L='Sleep after (seconds, 0 never)';S='S';U='29f6c1db-86da-48c5-9fdb-f2b67b1f44da';T='N';Min=0;Max=99999},
 @{G='Power saving off';K='hib';L='Hibernate after (seconds, 0 never)';S='S';U='9d7815a6-7ee4-497e-8888-515a05f02364';T='N';Min=0;Max=99999},
 @{G='Power saving off';K='disp';L='Display off after (seconds, 0 never)';S='V';U='3c0bc021-c8a8-4e07-a973-6b14cbcb2b7e';T='N';Min=0;Max=99999},
 @{G='Power saving off';K='wifi';L='Wi-Fi power mode';S='W';U='12bbebe6-58d6-4636-95bb-3217ef867c1a';T='E';O=@(@(0,'Maximum performance'),@(1,'Low saving'),@(2,'Medium saving'),@(3,'Maximum saving'))},
 @{G='Power saving off';K='gpu';L='Graphics power preference';S='G';U='dd848b2a-8a5a-4451-9ae2-39cd41658f6c';T='E';O=@(@(0,'Power saving'),@(1,'Balanced'),@(2,'Maximum performance'))}
)
$CpuRowByGuid=@{}; foreach($r in $CpuRows){ $CpuRowByGuid[$r.U.ToLower()]=$r }
$CpuAdvUI=$null
$CpuG=@{Min='893dee8e-2bef-41e0-89c6-b55d0929964c';Park='0cc5b647-c1df-4637-891a-dec35c318583'}
foreach($r in $CpuRows){ $CpuG[$r.K]=$r.U }
function New-CpuPreset($pairs){ $h=@{}; for($i=0;$i -lt $pairs.Count;$i+=2){ $h[$CpuG[$pairs[$i]].ToLower()]=$pairs[$i+1] }; $h }
$ExtVals=@('Min',100,'max',100,'boost',2,'boostpol',100,'epp',0,'epp1',0,'auto',1,'autowin',1000,'Park',100,'maxcores',100,'parkinc',1,'parkdec',100,'incpol',2,'check',5,'sched',2,'short',2,'cool',1,'usb',0,'usb3',0,'pcie',0,'disk',0,'sleep',0,'hib',0,'wifi',0,'gpu',2)
$CpuPresets=@{
 Extreme=(New-CpuPreset $ExtVals)
 Insane=(New-CpuPreset ($ExtVals+@('idle',1,'sched',1,'short',1)))
 Gaming=(New-CpuPreset @('Min',90,'max',100,'boost',2,'boostpol',100,'epp',10,'auto',1,'Park',100,'maxcores',100,'incpol',2,'check',10,'sched',2,'short',2,'cool',1,'usb',0,'pcie',0,'wifi',0,'gpu',2))
 Battery=(New-CpuPreset @('Min',5,'max',70,'boost',0,'boostpol',0,'epp',80,'Park',5,'cool',0,'usb',1,'usb3',1,'pcie',2,'wifi',3,'gpu',0))
}
function Cpu-ReadAll($plan){
  $m=@{}
  try{
    $r=Pcfg @('/qh',$plan); $cur=$null; $hx=@()
    foreach($l in ($r.Out -split "`r?`n")){
      if($l -match '([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})'){ if($cur -and $hx.Count -ge 2){ $m[$cur]=[pscustomobject]@{AC=$hx[$hx.Count-2];DC=$hx[$hx.Count-1]} }; $cur=$Matches[1].ToLower(); $hx=@() }
      elseif($l -match '0x([0-9a-fA-F]{8})\s*$'){ $hx+=[Convert]::ToInt64($Matches[1],16) }
    }
    if($cur -and $hx.Count -ge 2){ $m[$cur]=[pscustomobject]@{AC=$hx[$hx.Count-2];DC=$hx[$hx.Count-1]} }
  }catch{}
  $m
}
function Cpu-MakeCtl($r){
  if($r.T -eq 'E'){
    $c=New-Object Windows.Controls.ComboBox; $c.Style=$Win.FindResource('Cb'); $c.Height=28; $c.FontSize=11.5; $c.Width=150; $c.Margin='0,3,8,3'
    foreach($o in $r.O){ [void]$c.Items.Add([string]$o[1]) }
  }else{
    $c=New-Object Windows.Controls.TextBox; $c.Style=$Win.FindResource('Tb'); $c.MaxLength=7; $c.Width=80; $c.Height=26; $c.HorizontalAlignment='Left'; $c.Margin='0,3,8,3'
  }
  $c
}
function Cpu-CtlSet($r,$c,$v){
  if($null -eq $v){ $c.IsEnabled=$false; if($r.T -eq 'E'){ $c.SelectedIndex=-1 }else{ $c.Text='n/a' }; return }
  $c.IsEnabled=$true
  if($r.T -eq 'E'){ $ix=-1; for($i=0;$i -lt $r.O.Count;$i++){ if([int64]$r.O[$i][0] -eq [int64]$v){ $ix=$i } }; $c.SelectedIndex=$ix }else{ $c.Text=[string]$v }
}
function Cpu-CtlGet($r,$c){
  if(-not $c.IsEnabled){ return $null }
  if($r.T -eq 'E'){ if($c.SelectedIndex -lt 0){ return $null }; return [int64]$r.O[$c.SelectedIndex][0] }
  $n=[int64]0; if([int64]::TryParse("$($c.Text)",[ref]$n)){ return [Math]::Max([int64]$r.Min,[Math]::Min([int64]$r.Max,$n)) }; $null
}
function Cpu-AdvBuild{
  $script:CpuAdvUI=@{}; $CpuAdv.Children.Clear()
  $hd=New-Object Windows.Controls.Grid; $hd.Margin='0,0,0,6'
  foreach($w in @('*','158','158')){ $cd=New-Object Windows.Controls.ColumnDefinition; if($w -eq '*'){ $cd.Width=[Windows.GridLength]::new(1,'Star') }else{ $cd.Width=[Windows.GridLength]::new([double]$w) }; [void]$hd.ColumnDefinitions.Add($cd) }
  $a=New-Object Windows.Controls.TextBlock; $a.Text='Plugged in (AC)'; $a.Foreground=(Brush '#9a9a9a'); $a.FontSize=11; [Windows.Controls.Grid]::SetColumn($a,1); $b=New-Object Windows.Controls.TextBlock; $b.Text='On battery (DC)'; $b.Foreground=(Brush '#9a9a9a'); $b.FontSize=11; [Windows.Controls.Grid]::SetColumn($b,2)
  [void]$hd.Children.Add($a); [void]$hd.Children.Add($b); [void]$CpuAdv.Children.Add($hd)
  $grp=''; $panel=$null; $first=$true
  foreach($r in $CpuRows){
    if($r.G -ne $grp){
      $grp=$r.G
      $h=New-Object Windows.Controls.TextBlock; $h.Text=[string]([char]0x25B8)+' '+$grp; $h.Foreground=(Brush '#d0d0d0'); $h.FontSize=12.5; $h.FontWeight='SemiBold'; $h.Margin='0,10,0,4'; $h.Cursor='Hand'
      $panel=New-Object Windows.Controls.StackPanel; $h.Tag=$panel; $h.DataContext=$grp
      if($first){ $panel.Visibility='Visible'; $h.Text=[string]([char]0x25BE)+' '+$grp; $first=$false }else{ $panel.Visibility='Collapsed' }
      $h.Add_MouseLeftButtonUp({ $p=$this.Tag; if($p.Visibility -eq 'Visible'){ $p.Visibility='Collapsed'; $this.Text=[string]([char]0x25B8)+' '+$this.DataContext }else{ $p.Visibility='Visible'; $this.Text=[string]([char]0x25BE)+' '+$this.DataContext } })
      [void]$CpuAdv.Children.Add($h); [void]$CpuAdv.Children.Add($panel)
    }
    $g=New-Object Windows.Controls.Grid
    foreach($w in @('*','158','158')){ $cd=New-Object Windows.Controls.ColumnDefinition; if($w -eq '*'){ $cd.Width=[Windows.GridLength]::new(1,'Star') }else{ $cd.Width=[Windows.GridLength]::new([double]$w) }; [void]$g.ColumnDefinitions.Add($cd) }
    $l=New-Object Windows.Controls.TextBlock; $l.Text=$r.L; $l.Foreground=(Brush '#d4d4d8'); $l.FontSize=12; $l.VerticalAlignment='Center'
    $ac=Cpu-MakeCtl $r; $dc=Cpu-MakeCtl $r; [Windows.Controls.Grid]::SetColumn($ac,1); [Windows.Controls.Grid]::SetColumn($dc,2)
    [void]$g.Children.Add($l); [void]$g.Children.Add($ac); [void]$g.Children.Add($dc); [void]$panel.Children.Add($g)
    $script:CpuAdvUI[$r.K]=@{AC=$ac;DC=$dc}
  }
}
function Cpu-AdvLoad($pl){
  if(-not $CpuAdvUI -or -not $pl){ return }
  $map=Cpu-ReadAll $pl.Guid
  foreach($r in $CpuRows){ $ui=$CpuAdvUI[$r.K]; $v=$map[$r.U.ToLower()]; foreach($side in 'AC','DC'){ if($null -eq $v){ Cpu-CtlSet $r $ui[$side] $null }else{ Cpu-CtlSet $r $ui[$side] $v.$side } } }
}
function Cpu-AdvApply($pl){
  $res=[pscustomobject]@{Ok=0;Fail=0;Ver=0;Tot=0}
  if(-not $CpuAdvUI){ return $res }
  $map=Cpu-ReadAll $pl.Guid; $want=@()
  foreach($r in $CpuRows){
    foreach($side in 'AC','DC'){
      $val=Cpu-CtlGet $r $CpuAdvUI[$r.K][$side]; if($null -eq $val){ continue }
      $cur=$map[$r.U.ToLower()]; if($null -eq $cur){ continue }
      if([int64]$cur.$side -eq [int64]$val){ continue }
      $sk="cpu|$($pl.Guid)|x:$($r.U)|$side"; if(-not $Snap.ContainsKey($sk)){ $Snap[$sk]=[int64]$cur.$side }
      if(Cpu-Set $pl.Guid $r.U $side $val $CpuSubs[$r.S]){ $res.Ok++; $want+=[pscustomobject]@{U=$r.U.ToLower();Side=$side;Val=$val} }else{ $res.Fail++ }
    }
  }
  if($want.Count){ $chk=Cpu-ReadAll $pl.Guid; foreach($w in $want){ $res.Tot++; if($chk[$w.U] -and [int64]$chk[$w.U].($w.Side) -eq [int64]$w.Val){ $res.Ver++ } } }
  $res
}
function Cpu-SetAny($plan,$key,$side,$val){
  if($key -like 'x:*'){ $u=$key.Substring(2); $row=$CpuRowByGuid[$u.ToLower()]; if($row){ return (Cpu-Set $plan $u $side $val $CpuSubs[$row.S]) }; return $false }
  Cpu-Set $plan $CpuSet[$key] $side $val
}
function Cpu-AdvPreset($name){
  $P=$CpuPresets[$name]; if(-not $P){ return }
  $script:CpuBusy=$true
  try{
    foreach($side in 'AC','DC'){
      $ui=$CpuUI[$side]
      if($P.ContainsKey($CpuG.Park.ToLower())){ Set-Pair $ui.PkOn $ui.PkOff $ui.PkV $P[$CpuG.Park.ToLower()] }
      if($P.ContainsKey($CpuG.Min.ToLower())){ Set-Pair $ui.FqOn $ui.FqOff $ui.FqV $P[$CpuG.Min.ToLower()] }
    }
    foreach($r in $CpuRows){ $k=$r.U.ToLower(); if($P.ContainsKey($k) -and $CpuAdvUI){ foreach($side in 'AC','DC'){ $c=$CpuAdvUI[$r.K][$side]; if($c.IsEnabled){ Cpu-CtlSet $r $c $P[$k] } } } }
  }finally{ $script:CpuBusy=$false }
  CpuMsg "Filled the '$name' values (core parking, clocks, boost and power saving). Press Apply to write them to the plan."
}
function Cpu-NewPlan($mode){
  try{
    CpuMsg "Creating the $mode plan..."; Flush
    $rx='[0-9a-fA-F]{8}(?:-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}'
    $r=Pcfg @('/duplicatescheme','e9a42b02-d5df-448d-aa00-03f14749eb61'); $m=[regex]::Match($r.Out,$rx)
    if(-not $m.Success){ $r=Pcfg @('/duplicatescheme','8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c'); $m=[regex]::Match($r.Out,$rx) }
    if(-not $m.Success){ CpuMsg 'Could not create a plan from the Windows performance templates.'; return }
    $g=$m.Value; [void](Pcfg @('/changename',$g,"Obsidian $mode"))
    $n=0; $f=0
    foreach($k in @($CpuPresets[$mode].Keys)){ $row=$CpuRowByGuid[$k]; $sub=$SubProc; if($row){ $sub=$CpuSubs[$row.S] }; foreach($side in 'AC','DC'){ if(Cpu-Set $g $k $side $CpuPresets[$mode][$k] $sub){ $n++ }else{ $f++ } } }
    [void](Pcfg @('/setactive',$g)); Cpu-Refresh $g; Cpu-Load
    CpuMsg "Plan 'Obsidian $mode' is active: $n values written, $f not supported by this PC. Delete the plan any time to go back."; Wlog "CPU new plan $mode $n"
  }catch{ CpuMsg "CPU error: $($_.Exception.Message)" }
}
function Cpu-Init{
  try{
    if(-not $CpuUI){ $script:CpuUI=New-CpuGroups }
    if(-not $CpuAdvUI){ Cpu-AdvBuild }
    Cpu-Info; Cpu-Refresh $null
    if(@($CpuPlans).Count -eq 0){ CpuMsg 'No power plans found (powercfg did not return any).'; return }
    Cpu-Load; $CpuStat.Text=''; Cpu-Live
  }catch{ CpuMsg "CPU page error: $($_.Exception.Message)"; Wlog "CPU INIT $($_.Exception.Message)" }
}
function Cpu-Read($ui){
  $o=@{}
  if($ui.PkOn.IsEnabled){ if($ui.PkOff.IsChecked){ $o.Park=100 }else{ $o.Park=(ClampPct $ui.PkV.Text 10) } }
  if($ui.FqOn.IsEnabled){ if($ui.FqOff.IsChecked){ $o.Freq=100 }else{ $o.Freq=(ClampPct $ui.FqV.Text 5) } }
  $o
}
function Cpu-Apply{
  try{
    $pl=Cpu-Sel; if(-not $pl){ CpuMsg 'No power plan selected.'; return }
    CpuMsg "Writing settings to '$($pl.Name)'..."; Flush
    $vals=@{AC=(Cpu-Read $CpuUI.AC);DC=(Cpu-Read $CpuUI.DC)}
    $keys=@(@($vals.AC.Keys)+@($vals.DC.Keys) | Select-Object -Unique)
    $cur=@{}; foreach($k in $keys){ $cur[$k]=Cpu-Get $pl.Guid $CpuSet[$k] }
    $ok=0; $fail=0; $written=@{AC=@{};DC=@{}}
    foreach($side in 'AC','DC'){
      $v=$vals[$side]
      foreach($k in @($v.Keys)){
        $sk="cpu|$($pl.Guid)|$k|$side"
        if($cur[$k] -and -not $Snap.ContainsKey($sk)){ $Snap[$sk]=$cur[$k].$side }
        if(Cpu-Set $pl.Guid $CpuSet[$k] $side $v[$k]){ $ok++; $written[$side][$k]=$v[$k] }else{ $fail++ }
      }
    }
    $adv=Cpu-AdvApply $pl; $ok+=$adv.Ok; $fail+=$adv.Fail
    Save-Snap
    if($pl.Active){ [void](Pcfg @('/setactive',$pl.Guid)) }
    $ver=$adv.Ver; $tot=$adv.Tot; $chk=@{}; foreach($k in $keys){ $chk[$k]=Cpu-Get $pl.Guid $CpuSet[$k] }
    foreach($side in 'AC','DC'){ foreach($k in @($written[$side].Keys)){ $tot++; if($chk[$k] -and [int]$chk[$k].$side -eq [int]$written[$side][$k]){ $ver++ } } }
    Cpu-Load
    $m="Applied to '$($pl.Name)': $ok settings written, $ver of $tot confirmed by reading the plan back"
    if($fail){ $m+="; $fail not supported by this CPU or plan" }
    if(-not $pl.Active){ $m+='. This plan is not active yet - press Make Active to use it.' }
    CpuMsg $m; Wlog "CPU $m"
  }catch{ CpuMsg "CPU error: $($_.Exception.Message)"; Wlog "CPU ERR $($_.Exception.Message)" }
}
function Cpu-MakeActive{
  try{
    $pl=Cpu-Sel; if(-not $pl){ return }
    $r=Pcfg @('/setactive',$pl.Guid)
    if($r.Code -eq 0){ Cpu-Refresh $pl.Guid; Cpu-Load; CpuMsg "Power plan '$($pl.Name)' is now active." }
    else{ CpuMsg "Could not activate the plan: $($r.Out.Trim())" }
  }catch{ CpuMsg "CPU error: $($_.Exception.Message)" }
}
function Cpu-Duplicate{
  try{
    $pl=Cpu-Sel; if(-not $pl){ return }
    $r=Pcfg @('/duplicatescheme',$pl.Guid); $m=[regex]::Match($r.Out,'[0-9a-fA-F]{8}(?:-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}')
    if($r.Code -ne 0 -or -not $m.Success){ CpuMsg "Could not duplicate the plan: $($r.Out.Trim())"; return }
    $new=$m.Value; [void](Pcfg @('/changename',$new,"$($pl.Name) (Obsidian)"))
    Cpu-Refresh $new; Cpu-Load; CpuMsg "Created '$($pl.Name) (Obsidian)'. Edit it, then press Make Active."
  }catch{ CpuMsg "CPU error: $($_.Exception.Message)" }
}
function Cpu-Delete{
  try{
    $pl=Cpu-Sel; if(-not $pl){ return }
    if($pl.Active){ CpuMsg 'The active plan cannot be deleted. Make another plan active first.'; return }
    if([Windows.MessageBox]::Show("Delete the power plan '$($pl.Name)'?",'Obsidian Optimizer','YesNo','Question') -ne 'Yes'){ return }
    $r=Pcfg @('/delete',$pl.Guid)
    if($r.Code -eq 0){ foreach($k in @($Snap.Keys | Where-Object { $_ -like "cpu|$($pl.Guid)|*" })){ $Snap.Remove($k) }; Save-Snap; Cpu-Refresh $null; Cpu-Load; CpuMsg "Deleted '$($pl.Name)'." }
    else{ CpuMsg "Could not delete the plan: $($r.Out.Trim())" }
  }catch{ CpuMsg "CPU error: $($_.Exception.Message)" }
}
function Cpu-Restore{
  try{
    $pl=Cpu-Sel; if(-not $pl){ return }
    $keys=@($Snap.Keys | Where-Object { $_ -like "cpu|$($pl.Guid)|*" })
    if($keys.Count -eq 0){ CpuMsg 'Nothing to restore: this app has not changed this plan yet.'; return }
    $n=0
    foreach($sk in $keys){ $p=$sk.Split('|'); if(Cpu-SetAny $p[1] $p[2] $p[3] $Snap[$sk]){ $Snap.Remove($sk); $n++ } }
    Save-Snap
    if($pl.Active){ [void](Pcfg @('/setactive',$pl.Guid)) }
    Cpu-Load; CpuMsg "Restored $n saved original values on '$($pl.Name)'."; Wlog "CPU restore $n"
  }catch{ CpuMsg "CPU error: $($_.Exception.Message)" }
}
function Cpu-Preset($name){
  try{
    if(@('Extreme','Insane','Gaming','Battery') -contains $name){ Cpu-AdvPreset $name; return }
    $P=@{Performance=@{Park=100;Freq=100};Balanced=@{Park=10;Freq=5};Efficiency=@{Park=5;Freq=5}}[$name]
    $script:CpuBusy=$true
    try{
      foreach($side in 'AC','DC'){
        $ui=$CpuUI[$side]; $v=$P
        Set-Pair $ui.PkOn $ui.PkOff $ui.PkV $v.Park; Set-Pair $ui.FqOn $ui.FqOff $ui.FqV $v.Freq
      }
    }finally{ $script:CpuBusy=$false }
    CpuMsg "Filled the '$name' values. Press Apply to write them to the plan."
  }catch{ CpuMsg "CPU error: $($_.Exception.Message)" }
}
$LiveCache=[hashtable]::Synchronized(@{Rows=@();Run=$true;Active=$false;Home=$false;NetDown=0.0;NetUp=0.0;Gpu=-1.0;Vram=0.0;Temp=0;GpuTemp=0;GpuErr=''})
$LivePS=$null
function Start-LiveWorker{
  $rs=[runspacefactory]::CreateRunspace(); $rs.Open(); $rs.SessionStateProxy.SetVariable('LC',$LiveCache)
  $ps=[powershell]::Create(); $ps.Runspace=$rs
  [void]$ps.AddScript({
    $smi=$null; foreach($sp in "$env:SystemRoot\System32\nvidia-smi.exe","$env:ProgramFiles\NVIDIA Corporation\NVSMI\nvidia-smi.exe"){ if(Test-Path $sp){ $smi=$sp; break } }
    while($LC.Run){
      if($LC.Active){
        try{ $LC.Rows=@(Get-CimInstance -ClassName Win32_PerfFormattedData_Counters_ProcessorInformation -ErrorAction Stop | Where-Object { $_.Name -match '^\d+,\d+$' } | ForEach-Object { [pscustomobject]@{Name=[string]$_.Name;Load=[double]$_.PercentProcessorTime;Perf=[double]$_.PercentProcessorPerformance;Freq=[double]$_.ProcessorFrequency;Park=[int]$_.ParkingStatus} }) }catch{ $LC.Rows=@() }
      }
      if($LC.Home){
        try{ $n=@(Get-CimInstance Win32_PerfFormattedData_Tcpip_NetworkInterface -ErrorAction Stop | Where-Object { $_.Name -notmatch 'isatap|Loopback|Teredo|Pseudo' }); $LC.NetDown=[double](($n | Measure-Object BytesReceivedPersec -Sum).Sum); $LC.NetUp=[double](($n | Measure-Object BytesSentPersec -Sum).Sum) }catch{}
        $g=-1.0; $v=0.0; $gt=0; $err=''
        if($smi){ try{ $o=@(& $smi --query-gpu=utilization.gpu,memory.used,temperature.gpu --format=csv,noheader,nounits 2>$null)[0]; $q=@("$o" -split ','); if($q.Count -ge 3){ $g=[double]($q[0].Trim()); $v=[double]($q[1].Trim())*1MB; $gt=[int]($q[2].Trim()) } }catch{ $err=$_.Exception.Message } }
        if($g -lt 0){
          try{
            $e=@(Get-CimInstance -Query 'SELECT Name,UtilizationPercentage FROM Win32_PerfFormattedData_GPUPerformanceCounters_GPUEngine' -ErrorAction Stop); $by=@{}
            foreach($x in $e){ if($x.Name -match 'engtype_(\w+)$'){ $k=$Matches[1]; $by[$k]=[double]$by[$k]+[double]$x.UtilizationPercentage } }
            $mx=0.0; foreach($k in @($by.Keys)){ if($by[$k] -gt $mx){ $mx=$by[$k] } }; $g=[Math]::Min(100.0,$mx)
            try{ $m=@(Get-CimInstance -Query 'SELECT DedicatedUsage FROM Win32_PerfFormattedData_GPUPerformanceCounters_GPUAdapterMemory' -ErrorAction Stop); $v=[double](($m | Measure-Object DedicatedUsage -Sum).Sum) }catch{}
          }catch{ $err=$_.Exception.Message }
        }
        $LC.Gpu=$g; $LC.Vram=$v; $LC.GpuTemp=$gt; $LC.GpuErr=$err
        try{ $t=@(Get-CimInstance -Namespace root/wmi -ClassName MSAcpi_ThermalZoneTemperature -ErrorAction Stop); if($t.Count){ $LC.Temp=[int][Math]::Round((($t | Measure-Object CurrentTemperature -Maximum).Maximum)/10-273.15) } }catch{}
      }
      Start-Sleep -Milliseconds 800
    }
  })
  [void]$ps.BeginInvoke(); $script:LivePS=$ps
}
function Cpu-Live{
  try{
    $rows=@($LiveCache.Rows | Sort-Object { $q=$_.Name -split ','; [int]$q[0]*1000+[int]$q[1] })
    if($rows.Count -eq 0){ $CpuLiveSum.Text='Reading cores...'; return }
    if(@($CoreCells).Count -ne $rows.Count){
      $CoreGrid.Children.Clear(); $script:CoreCells=@(); $CoreGrid.Columns=[Math]::Min(4,$rows.Count)
      for($i=0;$i -lt $rows.Count;$i++){
        $g=[Windows.Markup.XamlReader]::Parse($CoreX); $g.FindName('Nm').Text="Thread $i"; [void]$CoreGrid.Children.Add($g)
        $script:CoreCells+=[pscustomobject]@{Ld=$g.FindName('Ld');Bar=$g.FindName('Bar');Fr=$g.FindName('Fr');Pk=$g.FindName('Pk')}
      }
    }
    $parked=0; $fsum=0; $fn=0
    for($i=0;$i -lt $rows.Count;$i++){
      $r=$rows[$i]; $c=@($CoreCells)[$i]
      $ld=[int][Math]::Min(100,$r.Load); $c.Ld.Text="$ld%"
      $st=$c.Bar.RenderTransform; $st.BeginAnimation([System.Windows.Media.ScaleTransform]::ScaleXProperty,(Anim $st.ScaleX ($ld/100) 450))
      $mhz=0.0
      if($r.Perf -gt 0 -and $MaxMHz -gt 0){ $mhz=$r.Perf*$MaxMHz/100 }elseif($r.Freq -gt 0){ $mhz=$r.Freq }
      if($mhz -gt 0){ $c.Fr.Text=('{0:N2} GHz' -f ($mhz/1000)); $fsum+=$mhz; $fn++ }else{ $c.Fr.Text='-' }
      if($r.Park -eq 1){ $parked++; $c.Pk.Text='PARKED'; $c.Pk.Foreground=(Brush '#b0875a') }else{ $c.Pk.Text='active'; $c.Pk.Foreground=(Brush '#6f8f7a') }
    }
    $avg=''; if($fn -gt 0){ $avg="   |   average clock $('{0:N2}' -f ($fsum/$fn/1000)) GHz" }
    $CpuLiveSum.Text="$($rows.Count) threads   |   $parked parked$avg"
  }catch{ $CpuLiveSum.Text='Live core data is not available on this system.' }
}
function Update-RPBtn{
  if($AutoRP){ $RPI.Text=[string][char]0xE73E; $RPT.Text='Auto restore: On'; $RPI.Foreground=(Brush '#d4d4d8') }
  else{ $RPI.Text=[string][char]0xE711; $RPT.Text='Auto restore: Off'; $RPI.Foreground=(Brush '#b0875a') }
}
function Set-Bg($on){
  try{
    if($on){
      $a=[Windows.MessageBox]::Show("This creates one scheduled task named $TaskName. It runs hidden with administrator rights at sign-in and every 4 hours to re-apply your saved tweaks.`nIts script is stored in a folder that only administrators can change.`n`nTurn it on?",'Obsidian Optimizer','YesNo','Question')
      if($a -ne 'Yes'){ $BgTg.IsChecked=$false; return }
      Install-Enforcer; Say 'Background mode is on. Your saved tweaks are kept applied.'; Wlog 'Background enforcer installed'
    }else{ Uninstall-Enforcer; Say 'Background mode is off.'; Wlog 'Background enforcer removed' }
  }catch{ $BgTg.IsChecked=$false; Say "Could not change background mode: $($_.Exception.Message)"; Wlog "BG ERR $($_.Exception.Message)" }
}
# ---------------- tool output window, background tools, undo
$OutX=@'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" WindowStyle="None" ResizeMode="NoResize" Width="700" Height="500" WindowStartupLocation="CenterOwner" Background="#0f0f0f" BorderBrush="#2d2d2d" BorderThickness="1" ShowInTaskbar="False" UseLayoutRounding="True" SnapsToDevicePixels="True" TextOptions.TextFormattingMode="Display" FontFamily="Segoe UI">
 <Grid Margin="18">
  <Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="*"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
  <Grid x:Name="Hd" Background="Transparent" Margin="0,0,0,12"><TextBlock x:Name="Ttl" Foreground="#eceff4" FontSize="16" FontWeight="SemiBold"/></Grid>
  <Border Grid.Row="1" CornerRadius="10" Background="#0e0e10" BorderBrush="#2d2d2d" BorderThickness="1"><TextBox x:Name="Tx" IsReadOnly="True" Background="Transparent" BorderThickness="0" Foreground="#d4d4d8" FontFamily="Consolas" FontSize="12.5" Padding="12" TextWrapping="NoWrap" HorizontalScrollBarVisibility="Auto" VerticalScrollBarVisibility="Auto" CaretBrush="#bdbdbd"/></Border>
  <StackPanel Grid.Row="2" Orientation="Horizontal" HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="BCopy" Content="Copy"/><Button x:Name="BOk" Content="Close"/></StackPanel>
 </Grid>
</Window>
'@
function Show-Out($title,$text){
  $w=[Windows.Markup.XamlReader]::Parse($OutX); $w.Resources=$Win.Resources; $w.Owner=$Win
  $w.FindName('Ttl').Text=$title; $tb=$w.FindName('Tx'); $tb.Text=$text
  $bc=$w.FindName('BCopy'); $bx=$w.FindName('BOk'); $bc.Style=$Win.FindResource('Btn'); $bx.Style=$Win.FindResource('Btn')
  $bc.Add_Click({ try{ [Windows.Clipboard]::SetText($tb.Text) }catch{} }.GetNewClosure()); $bx.Add_Click({ $w.Close() }.GetNewClosure())
  $w.FindName('Hd').Add_MouseLeftButtonDown({ try{ $w.DragMove() }catch{} }.GetNewClosure())
  [void]$w.ShowDialog()
}
$AsyncBusy=$false
$WifiPre=@'
function Wifi-Adapters{ @(Get-NetAdapter -Physical -ErrorAction SilentlyContinue | Where-Object { $_.PhysicalMediaType -match '802\.11|Wireless' -or $_.InterfaceDescription -match 'Wi-?Fi|Wireless|WLAN|802\.11' }) }
function Wifi-File{ "$AppDir\wifi-backup.json" }
function Wifi-PwIdx($scheme){
  $h=@(); foreach($l in @(powercfg /q $scheme 19cbb8fa-5279-450e-9fac-8a3d5fedd0c1 12bbebe6-58d6-4636-95bb-3217ef867c1a)){ if($l -match '0x([0-9a-fA-F]{8})\s*$'){ $h+=[Convert]::ToInt64($Matches[1],16) } }
  if($h.Count -ge 2){ [pscustomobject]@{AC=$h[$h.Count-2];DC=$h[$h.Count-1]} }else{ $null }
}
function Wifi-ClassKey($desc){
  $b='HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e972-e325-11ce-bfc1-08002be10318}'
  foreach($k in @(Get-ChildItem $b -ErrorAction SilentlyContinue | Where-Object { $_.PSChildName -match '^\d{4}$' })){ if((Get-ItemProperty -LiteralPath $k.PSPath -ErrorAction SilentlyContinue).DriverDesc -eq $desc){ return $k.PSPath } }
  $null
}
function Wifi-Boost{
  $ad=@(Wifi-Adapters); if(-not $ad.Count){ return 'No Wi-Fi adapter was found on this PC.' }
  $bf=Wifi-File; $st=$null
  if(Test-Path -LiteralPath $bf){ try{ $st=Get-Content -LiteralPath $bf -Raw | ConvertFrom-Json }catch{} }
  if(-not $st){ $st=[pscustomobject]@{Props=@();Pnp=@();Pw=@();Direct=@()} }
  foreach($p in 'Props','Pnp','Pw','Direct'){ if(-not $st.PSObject.Properties[$p]){ Add-Member -InputObject $st -NotePropertyName $p -NotePropertyValue @() } }
  $want=@(
   @('Roaming Aggress',@('Lowest','^1\b','Low'),'roaming aggressiveness lowest'),
   @('Preferred Band|Prefer.*Band|Band Preference',@('5\s?G'),'prefer the 5 GHz band'),
   @('Throughput Booster',@('^Enabled$','^On$'),'throughput booster on'),
   @('U-?APSD',@('^Disabled$','^Off$'),'U-APSD power saving off'),
   @('MIMO Power Save',@('No SMPS','^Disabled$'),'MIMO power save off'),
   @('MU-?MIMO',@('^Enabled$','^On$'),'MU-MIMO on'),
   @('Beamform',@('^Enabled$','^On$'),'beamforming on'),
   @('Packet Coalescing',@('^Disabled$'),'packet coalescing off'),
   @('Interrupt Moderation',@('^Disabled$','^Off$'),'interrupt moderation off'),
   @('BG Scan',@('^Always$','^Enabled$'),'background scans blocked while you transfer data'),
   @('Wake on (Magic|Pattern)|WoWLAN|Sleep on WoWLAN',@('^Disabled$','^Off$'),'wake-on-WLAN off'),
   @('Transmit Power',@('Highest','5'),'transmit power highest'),
   @('Wireless Mode',@('ax','ac'),'fastest wireless standard'),
   @('Fat Channel Intolerant',@('^Disabled$'),'wide channel tolerance on')
  )
  $o=@(); $n=0
  foreach($a in $ad){
    $props=@(Get-NetAdapterAdvancedProperty -Name $a.Name -ErrorAction SilentlyContinue)
    foreach($w in $want){
      foreach($p in @($props | Where-Object { $_.DisplayName -match $w[0] })){
        try{
          $vals=@($p.ValidDisplayValues); $pick=$null
          foreach($rx in $w[1]){ $m=@($vals | Where-Object { $_ -match $rx }); if($m.Count){ $pick=$m[0]; break } }
          if($pick -and $p.DisplayValue -ne $pick){
            if(-not @($st.Props | Where-Object { $_.A -eq $a.Name -and $_.N -eq $p.DisplayName }).Count){ $st.Props=@($st.Props)+[pscustomobject]@{A=$a.Name;N=$p.DisplayName;V=[string]$p.DisplayValue} }
            Set-NetAdapterAdvancedProperty -Name $a.Name -DisplayName $p.DisplayName -DisplayValue $pick -ErrorAction Stop; $n++; $o+="  $($a.Name): $($p.DisplayName) = $pick"
          }
        }catch{}
      }
    }
    $ck=Wifi-ClassKey $a.InterfaceDescription
    if($ck){ try{ $old=(Get-ItemProperty -LiteralPath $ck -Name PnPCapabilities -ErrorAction SilentlyContinue).PnPCapabilities; if(-not @($st.Pnp | Where-Object { $_.K -eq $ck }).Count){ $st.Pnp=@($st.Pnp)+[pscustomobject]@{K=$ck;Ex=($null -ne $old);V=$old} }; [void](New-ItemProperty -LiteralPath $ck -Name PnPCapabilities -Value 24 -PropertyType DWord -Force); $o+="  $($a.Name): Windows may no longer switch the adapter off to save power (applies after a restart)" }catch{} }
  }
  $pw=0
  foreach($l in @(powercfg /list)){ if($l -match '([0-9a-fA-F]{8}(?:-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12})'){ $g=$Matches[1]
    try{ $px=Wifi-PwIdx $g; if($px){ if(-not @($st.Pw | Where-Object { $_.S -eq $g }).Count){ $st.Pw=@($st.Pw)+[pscustomobject]@{S=$g;AC=$px.AC;DC=$px.DC} }; [void](powercfg /setacvalueindex $g 19cbb8fa-5279-450e-9fac-8a3d5fedd0c1 12bbebe6-58d6-4636-95bb-3217ef867c1a 0); [void](powercfg /setdcvalueindex $g 19cbb8fa-5279-450e-9fac-8a3d5fedd0c1 12bbebe6-58d6-4636-95bb-3217ef867c1a 0); $pw++ }
    }catch{} } }
  [void](powercfg /setactive SCHEME_CURRENT)
  $dn=0
  foreach($d in @(Get-PnpDevice -FriendlyName 'Microsoft Wi-Fi Direct Virtual Adapter*' -ErrorAction SilentlyContinue | Where-Object { $_.Status -eq 'OK' })){ try{ Disable-PnpDevice -InstanceId $d.InstanceId -Confirm:$false -ErrorAction Stop; $st.Direct=@($st.Direct)+$d.InstanceId; $dn++ }catch{} }
  $dns=''; try{ if(Get-Command Dns-Apply -ErrorAction SilentlyContinue){ $dns=Dns-Apply } }catch{ $dns='DNS: '+$_.Exception.Message }
  try{ Clear-DnsClientCache }catch{}
  $st | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $bf -Encoding UTF8
  $rc=''; try{ $prof=''; foreach($l in ((netsh wlan show interfaces | Out-String) -split "`n")){ if($l -match '^\s*(Profile|Profil|Perfil)\s*:\s*(.+?)\s*$'){ $prof=$Matches[2]; break } }
    if($prof){ [void](netsh wlan disconnect); Start-Sleep -Seconds 2; [void](netsh wlan connect "name=$prof"); Start-Sleep -Seconds 3; $rc="Reconnected to '$prof' so Windows picks the strongest access point" } }catch{}
  $h=@("WI-FI BOOST DONE for $($ad.Count) adapter(s)",'',"$n adapter settings changed:")+$o+@('',"Power: Wi-Fi power mode set to maximum performance in $pw power plan(s)","Virtual adapters: $dn Wi-Fi Direct virtual adapter(s) switched off (less background scanning)",'Cache: DNS cache flushed')
  if($dns){ $h+=@('',$dns) }
  if($rc){ $h+=@('',$rc) }
  $h+=@('','Settings your adapter does not offer are skipped. Undo any time with Wi-Fi: undo the boost.','For the biggest real gain also run the signal and channel check, use the 5 GHz network and move closer to the router.')
  $h -join "`n"
}
function Wifi-Restore{
  $bf=Wifi-File; if(-not (Test-Path -LiteralPath $bf)){ return 'There is no saved Wi-Fi setting. Nothing to undo.' }
  $st=Get-Content -LiteralPath $bf -Raw | ConvertFrom-Json; $n=0
  foreach($p in @($st.Props)){ try{ Set-NetAdapterAdvancedProperty -Name $p.A -DisplayName $p.N -DisplayValue $p.V -ErrorAction Stop; $n++ }catch{} }
  foreach($k in @($st.Pnp)){ try{ if($k.Ex){ [void](New-ItemProperty -LiteralPath $k.K -Name PnPCapabilities -Value ([int]$k.V) -PropertyType DWord -Force) }else{ Remove-ItemProperty -LiteralPath $k.K -Name PnPCapabilities -ErrorAction SilentlyContinue } }catch{} }
  foreach($x in @($st.Pw)){ $g=$x.S; if(-not $g){ $g='SCHEME_CURRENT' }; try{ [void](powercfg /setacvalueindex $g 19cbb8fa-5279-450e-9fac-8a3d5fedd0c1 12bbebe6-58d6-4636-95bb-3217ef867c1a ([int64]$x.AC)); [void](powercfg /setdcvalueindex $g 19cbb8fa-5279-450e-9fac-8a3d5fedd0c1 12bbebe6-58d6-4636-95bb-3217ef867c1a ([int64]$x.DC)) }catch{} }
  [void](powercfg /setactive SCHEME_CURRENT)
  foreach($id in @($st.Direct)){ try{ Enable-PnpDevice -InstanceId $id -Confirm:$false -ErrorAction Stop }catch{} }
  $d=''; try{ if(Test-Path -LiteralPath "$AppDir\dns-backup.json"){ $d=' '+(Dns-Restore) } }catch{}
  Remove-Item -LiteralPath $bf -Force -ErrorAction SilentlyContinue
  "Wi-Fi settings restored: $n adapter setting(s), the power saving option, the Wi-Fi power mode and the virtual adapters are back to what they were.$d"
}
function Wifi-Report{
  $o=@(); $i=(netsh wlan show interfaces | Out-String).Trim()
  if(-not $i){ return 'No Wi-Fi connection information is available.' }
  $o+='YOUR CONNECTION'; $o+=$i; $o+=''
  $sig=0; foreach($l in ($i -split "`n")){ if($l -match '(\d{1,3})\s*%'){ $sig=[int]$Matches[1]; break } }
  if($sig -gt 0){ if($sig -lt 50){ $o+="Signal $sig percent is weak. Move closer to the router or use a repeater, no tweak fixes a weak signal." }elseif($sig -lt 75){ $o+="Signal $sig percent is fair. Closer to the router would help." }else{ $o+="Signal $sig percent is good." } }
  $net=(netsh wlan show networks mode=bssid | Out-String); $cnt=@{}
  foreach($l in ($net -split "`n")){ if($l -match '^\s*(Channel|Kanal|Canal|Canale)\s*:\s*(\d+)'){ $c=[int]$Matches[2]; if($cnt.ContainsKey($c)){ $cnt[$c]++ }else{ $cnt[$c]=1 } } }
  if($cnt.Count){
    $o+=''; $o+='NETWORKS AROUND YOU PER CHANNEL'
    foreach($k in ($cnt.Keys | Sort-Object)){ $o+=("  channel {0,3}: {1} network(s)" -f $k,$cnt[$k]) }
    $best24=@(1,6,11 | Sort-Object { if($cnt.ContainsKey($_)){ $cnt[$_] }else{ 0 } })[0]
    $o+=''; $o+="Least crowded 2.4 GHz channel: $best24 (set it in your router)"
    $five=@(36,40,44,48,149,153,157,161 | Sort-Object { if($cnt.ContainsKey($_)){ $cnt[$_] }else{ 0 } })[0]
    $o+="Least crowded 5 GHz channel: $five (set it in your router, 80 MHz width if your router offers it)"
  }
  $o+=''; $o+='Biggest real Wi-Fi gains: use the 5 GHz network, sit closer, set the router to a free channel, and use a cable for gaming if you can.'
  $o -join "`n"
}
'@
$InspPre=@'
function Insp-Tbl($rows){ (@($rows) | Format-Table -AutoSize | Out-String -Width 230).TrimEnd() }
function Insp-Gen($n){
  if($n -match 'Core\(TM\) Ultra'){ return 'Intel Core Ultra (Meteor Lake or newer)' }
  if($n -match 'i[3579]-(\d{4,5})'){ $m=$Matches[1]; if($m.Length -eq 5){ $g=$m.Substring(0,2) }else{ $g=$m.Substring(0,1) }; return "Intel Core, generation $g (read from the model number)" }
  if($n -match 'Ryzen \d (?:PRO )?(\d)\d{3}'){ $z=@{'1'='Zen';'2'='Zen+';'3'='Zen 2';'4'='Zen 2 (APU)';'5'='Zen 3';'6'='Zen 3+ (mobile)';'7'='Zen 4';'8'='Zen 4 (APU)';'9'='Zen 5'}; $k=$Matches[1]; if($z.ContainsKey($k)){ return "AMD Ryzen, $($z[$k]) (from the model number, approximate for mobile chips)" } }
  'not identified from the name'
}
function Insp-CpuSets{
  if(-not ('OI.CS' -as [type])){ Add-Type -TypeDefinition 'using System;using System.Runtime.InteropServices;namespace OI{ public static class CS{ [DllImport("kernel32.dll",SetLastError=true)] static extern bool GetSystemCpuSetInformation(IntPtr info,uint len,out uint ret,IntPtr proc,uint flags); public static byte[] Get(){ uint n; GetSystemCpuSetInformation(IntPtr.Zero,0,out n,IntPtr.Zero,0); if(n==0) return null; IntPtr p=Marshal.AllocHGlobal((int)n); try{ if(!GetSystemCpuSetInformation(p,n,out n,IntPtr.Zero,0)) return null; byte[] b=new byte[n]; Marshal.Copy(p,b,0,(int)n); return b; } finally{ Marshal.FreeHGlobal(p); } } } }' }
  $b=[OI.CS]::Get(); $o=@(); if(-not $b){ return $o }
  $i=0
  while($i+24 -le $b.Length){
    $sz=[int][BitConverter]::ToUInt32($b,$i); if($sz -lt 24){ break }; $ty=[BitConverter]::ToUInt32($b,$i+4)
    if($ty -eq 0){ $o+=[pscustomobject]@{Cpu=[int]$b[$i+14];Core=[int]$b[$i+15];Cache=[int]$b[$i+16];Numa=[int]$b[$i+17];Eff=[int]$b[$i+18]} }
    $i+=$sz
  }
  $o
}
function Insp-Cpu{
  $o=@(); $p=@(Get-CimInstance Win32_Processor)[0]
  $o+="CPU: $($p.Name)"; $o+="Identified as: $(Insp-Gen $p.Name)"
  $o+="Sockets: $(@(Get-CimInstance Win32_Processor).Count), cores: $($p.NumberOfCores), logical processors: $($p.NumberOfLogicalProcessors)"
  $o+="Base clock (reported): $($p.MaxClockSpeed) MHz, L2 cache: $($p.L2CacheSize) KB, L3 cache: $($p.L3CacheSize) KB"
  $o+="Virtualization enabled in BIOS: $($p.VirtualizationFirmwareEnabled), second level address translation: $($p.SecondLevelAddressTranslationExtensions)"
  $s=@(Insp-CpuSets)
  if($s.Count){
    $phys=@($s | Select-Object -ExpandProperty Core -Unique).Count; $eff=@($s | Select-Object -ExpandProperty Eff -Unique | Sort-Object)
    $o+="Hyper-Threading / SMT: $(if($s.Count -gt $phys){'on'}else{'off or not available'}) ($($s.Count) logical processors on $phys physical cores)"
    if($eff.Count -gt 1){ $hi=($eff | Select-Object -Last 1); $lo=($eff | Select-Object -First 1); $o+="Hybrid CPU: yes. Performance-core threads: $(@($s | Where-Object { $_.Eff -eq $hi }).Count), efficiency-core threads: $(@($s | Where-Object { $_.Eff -eq $lo }).Count)" }else{ $o+='Hybrid CPU: no, all cores are the same type' }
    $o+="Cache groups (L3 or chiplet domains): $(@($s | Select-Object -ExpandProperty Cache -Unique).Count), NUMA nodes: $(@($s | Select-Object -ExpandProperty Numa -Unique).Count)"
    $o+=''; $o+='Logical processor map (higher efficiency class = faster core):'; $o+=Insp-Tbl ($s | Select-Object @{n='Logical';e={$_.Cpu}},@{n='Core';e={$_.Core}},@{n='Cache group';e={$_.Cache}},@{n='NUMA';e={$_.Numa}},@{n='Efficiency class';e={$_.Eff}})
  }
  try{ $f=Get-CimInstance Win32_PerfFormattedData_Counters_ProcessorInformation | Where-Object { $_.Name -eq '_Total' } | Select-Object -First 1; if($f){ $o+=''; $o+="Right now: $($f.ProcessorFrequency) MHz, $($f.PercentOfMaximumFrequency) percent of maximum frequency, performance limit $($f.PercentPerformanceLimit) percent"; if([int]$f.PercentPerformanceLimit -lt 100){ $o+='The CPU is being limited (thermal, power or a power plan limit) at this moment.' }else{ $o+='No throttling at this moment.' } } }catch{}
  $o -join "`n"
}
function Insp-CpuPower{ "Power settings of the active plan, processor group (raw powercfg output, includes boost, EPP, parking and idle values):`n`n"+((powercfg /qh SCHEME_CURRENT SUB_PROCESSOR | Out-String).Trim()) }
function Insp-Memory{
  $o=@(); $m=@(Get-CimInstance Win32_PhysicalMemory)
  $o+="Installed memory: $([Math]::Round(($m | Measure-Object Capacity -Sum).Sum/1GB,1)) GB in $($m.Count) stick(s)"
  $o+=Insp-Tbl ($m | Select-Object @{n='Slot';e={$_.DeviceLocator}},@{n='GB';e={[Math]::Round($_.Capacity/1GB,0)}},@{n='Rated MHz';e={$_.Speed}},@{n='Running MHz';e={$_.ConfiguredClockSpeed}},@{n='Maker';e={$_.Manufacturer}},@{n='Part';e={$_.PartNumber.Trim()}})
  if(@($m | Where-Object { $_.ConfiguredClockSpeed -and $_.Speed -and $_.ConfiguredClockSpeed -lt $_.Speed }).Count){ $o+='Some sticks run slower than their rating. Turn on XMP or EXPO in the BIOS.' }
  if($m.Count -eq 1){ $o+='Single stick: no dual channel.' }
  try{ $pm=Get-CimInstance Win32_PerfFormattedData_PerfOS_Memory; $g={ param($x) [Math]::Round([double]$x/1GB,2) }
    $o+=''; $o+="Commit: $(& $g $pm.CommittedBytes) GB of limit $(& $g $pm.CommitLimit) GB"
    $o+="Standby cache: $(& $g ([double]$pm.StandbyCacheNormalPriorityBytes+[double]$pm.StandbyCacheReserveBytes+[double]$pm.StandbyCacheCoreBytes)) GB, modified: $(& $g $pm.ModifiedPageListBytes) GB, free and zeroed: $(& $g $pm.FreeAndZeroPageListBytes) GB"
    $o+="Non-paged pool: $([Math]::Round([double]$pm.PoolNonpagedBytes/1MB,0)) MB, paged pool: $([Math]::Round([double]$pm.PoolPagedBytes/1MB,0)) MB (a pool that keeps growing points to a driver leak)"
    $o+="Page faults per second: $($pm.PageFaultsPersec), pages input per second: $($pm.PagesInputPersec)" }catch{}
  try{ $o+=''; $o+='Pagefile:'; $o+=Insp-Tbl (Get-CimInstance Win32_PageFileUsage | Select-Object @{n='File';e={$_.Name}},@{n='Size MB';e={$_.AllocatedBaseSize}},@{n='In use MB';e={$_.CurrentUsage}},@{n='Peak MB';e={$_.PeakUsage}}) }catch{}
  try{ $cs=Get-CimInstance Win32_ComputerSystem; $o+="Pagefile managed by Windows: $($cs.AutomaticManagedPagefile)" }catch{}
  try{ $cc=Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\CrashControl'; $o+="Crash dump type (0 none, 1 complete, 2 kernel, 3 small, 7 automatic): $($cc.CrashDumpEnabled)" }catch{}
  try{ $o+="Memory compression: $((Get-MMAgent).MemoryCompression), page combining: $((Get-MMAgent).PageCombining), application launch prefetch: $((Get-MMAgent).ApplicationLaunchPrefetching)" }catch{}
  $o -join "`n"
}
function Insp-Procs{
  $r=Get-Process -ErrorAction SilentlyContinue | Sort-Object WorkingSet64 -Descending | Select-Object -First 20 @{n='Process';e={$_.ProcessName}},@{n='Id';e={$_.Id}},@{n='Working set MB';e={[Math]::Round($_.WorkingSet64/1MB)}},@{n='Private MB';e={[Math]::Round($_.PrivateMemorySize64/1MB)}},@{n='Handles';e={$_.HandleCount}}
  "Top 20 programs by memory. A program whose private memory or handle count keeps growing over time may be leaking.`n`n"+(Insp-Tbl $r)
}
function Insp-Storage{
  $o=@()
  foreach($d in @(Get-PhysicalDisk -ErrorAction SilentlyContinue)){
    $o+="$($d.FriendlyName): $($d.MediaType), bus $($d.BusType), $([Math]::Round($d.Size/1GB)) GB, health $($d.HealthStatus), firmware $($d.FirmwareVersion)"
    try{ $rc=$d | Get-StorageReliabilityCounter -ErrorAction Stop; $o+="   temperature $($rc.Temperature) C, wear $($rc.Wear) percent used, power-on hours $($rc.PowerOnHours), read errors $($rc.ReadErrorsTotal), write errors $($rc.WriteErrorsTotal)" }catch{ $o+='   (this drive does not report health counters)' }
    try{ $ap=$d | Get-StorageAdvancedProperty -ErrorAction Stop; $o+="   write cache enabled: $($ap.IsDeviceCacheEnabled), power protected: $($ap.IsPowerProtected)" }catch{}
  }
  $o+=''; $o+='TRIM (DisableDeleteNotify = 0 means TRIM is on):'; $o+=((fsutil behavior query DisableDeleteNotify | Out-String).Trim())
  try{ $o+=''; $o+='Storage controllers:'; $o+=Insp-Tbl (Get-CimInstance Win32_IDEController | Select-Object Name,Manufacturer,Status); $o+=Insp-Tbl (Get-CimInstance Win32_SCSIController | Select-Object Name,Manufacturer,Status) }catch{}
  try{ $o+=''; foreach($sv in 'stornvme','storahci','iaStorAfs','iaStorV'){ $x=Get-CimInstance Win32_SystemDriver -Filter "Name='$sv'" -ErrorAction SilentlyContinue; if($x){ $o+="Driver $sv : $($x.State), start mode $($x.StartMode)" } } }catch{}
  try{ $t=(schtasks /query /tn '\Microsoft\Windows\Defrag\ScheduledDefrag' /fo list | Out-String).Trim(); $o+=''; $o+='Optimize Drives schedule:'; $o+=$t }catch{}
  $o -join "`n"
}
function Insp-Pci{
  $o=@(); $k='DEVPKEY_PciDevice_CurrentLinkSpeed','DEVPKEY_PciDevice_CurrentLinkWidth','DEVPKEY_PciDevice_MaxLinkSpeed','DEVPKEY_PciDevice_MaxLinkWidth'
  $sp=@{1='2.5 GT/s (gen 1)';2='5 GT/s (gen 2)';3='8 GT/s (gen 3)';4='16 GT/s (gen 4)';5='32 GT/s (gen 5)'}
  $rows=@()
  foreach($d in @(Get-PnpDevice -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.InstanceId -like 'PCI\*' -and ($_.Class -in 'Display','Net','NVMe','SCSIAdapter','USB','HDC','System' -or $_.FriendlyName -match 'NVMe|Ethernet|Wi-Fi|Wireless|Graphics|GeForce|Radeon') })){
    $v=@{}; foreach($n in $k){ try{ $v[$n]=(Get-PnpDeviceProperty -InstanceId $d.InstanceId -KeyName $n -ErrorAction Stop).Data }catch{ $v[$n]=$null } }
    if($null -ne $v[$k[0]]){ $rows+=[pscustomobject]@{Device=$d.FriendlyName;Class=$d.Class;Now="$($sp[[int]$v[$k[0]]]) x$($v[$k[1]])";Max="$($sp[[int]$v[$k[2]]]) x$($v[$k[3]])"} }
  }
  $o+='PCIe link speed of your devices (a graphics card often shows a lower speed when idle to save power, check again under load):'; $o+=Insp-Tbl $rows
  $o+=''; $o+='All PCI devices:'; $o+=Insp-Tbl (Get-PnpDevice -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.InstanceId -like 'PCI\*' } | Select-Object Class,FriendlyName,Status | Sort-Object Class)
  $o -join "`n"
}
function Insp-Msi{
  $rows=@()
  foreach($d in @(Get-PnpDevice -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.InstanceId -like 'PCI\*' })){
    $kp='HKLM:\SYSTEM\CurrentControlSet\Enum\'+$d.InstanceId+'\Device Parameters\Interrupt Management\MessageSignaledInterruptProperties'
    $m=$null; $l=$null; try{ $x=Get-ItemProperty -LiteralPath $kp -ErrorAction Stop; $m=$x.MSISupported; $l=$x.MessageNumberLimit }catch{}
    $st='not set (driver default)'; if($m -eq 1){ $st='MSI on' }elseif($m -eq 0){ $st='MSI off' }
    $rows+=[pscustomobject]@{Device=$d.FriendlyName;Class=$d.Class;Mode=$st;Limit=$l}
  }
  "Message signaled interrupts (MSI) per PCI device. Use Latency page, Advanced: MSI mode, to change the graphics card and network adapters.`n`n"+(Insp-Tbl ($rows | Sort-Object Class))
}
function Insp-Irq{ "IRQ resources (shared IRQs show up more than once):`n`n"+(Insp-Tbl (Get-CimInstance Win32_IRQResource | Select-Object @{n='IRQ';e={$_.IRQNumber}},@{n='Hardware';e={$_.Hardware}},@{n='Trigger';e={$_.TriggerType}},@{n='Name';e={$_.Name}} | Sort-Object IRQ)) }
function Insp-Usb{
  $o=@('USB controllers, hubs and devices:'); $d=@(Get-PnpDevice -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.Class -eq 'USB' -or $_.InstanceId -like 'USB\*' })
  $o+=''; $o+='Controllers:'; $o+=Insp-Tbl ($d | Where-Object { $_.FriendlyName -match 'Host Controller|xHCI|EHCI' } | Select-Object FriendlyName,Status)
  $o+=''; $o+='Hubs:'; $o+=Insp-Tbl ($d | Where-Object { $_.FriendlyName -match 'Hub' } | Select-Object FriendlyName,Status)
  $o+=''; $o+='Devices:'; $o+=Insp-Tbl ($d | Where-Object { $_.FriendlyName -notmatch 'Host Controller|xHCI|EHCI|Hub' } | Select-Object FriendlyName,Status,InstanceId)
  try{ $o+=''; $o+='Devices that Windows may switch off to save power (selective suspend):'; $o+=Insp-Tbl (Get-CimInstance -Namespace root\wmi -ClassName MSPower_DeviceEnable -ErrorAction Stop | Where-Object { $_.InstanceName -like 'USB*' } | Select-Object @{n='Device';e={$_.InstanceName}},Enable) }catch{}
  $o -join "`n"
}
function Insp-Net{
  $o=@()
  foreach($a in @(Get-NetAdapter -Physical -ErrorAction SilentlyContinue)){
    $o+="== $($a.Name): $($a.InterfaceDescription), $($a.Status), $($a.LinkSpeed), driver $($a.DriverVersion) ($($a.DriverDate))"
    try{ $o+="   MTU: $((Get-NetIPInterface -InterfaceIndex $a.ifIndex -AddressFamily IPv4 -ErrorAction Stop).NlMtu)" }catch{}
    try{ $r=Get-NetAdapterRss -Name $a.Name -ErrorAction Stop; $o+="   RSS: $($r.Enabled), queues $($r.NumberOfReceiveQueues), base processor $($r.BaseProcessorNumber), max processors $($r.MaxProcessors), profile $($r.Profile)" }catch{ $o+='   RSS: not supported' }
    try{ $c=Get-NetAdapterChecksumOffload -Name $a.Name -ErrorAction Stop; $o+="   Checksum offload: IPv4 $($c.IpIPv4Enabled), TCP $($c.TcpIPv4Enabled), UDP $($c.UdpIPv4Enabled)" }catch{}
    try{ $l=Get-NetAdapterLso -Name $a.Name -ErrorAction Stop; $o+="   Large send offload: IPv4 $($l.IPv4Enabled), IPv6 $($l.IPv6Enabled)" }catch{}
    try{ $w=Get-NetAdapterPowerManagement -Name $a.Name -ErrorAction Stop; $o+="   Power: allow computer to turn off device $($w.AllowComputerToTurnOffDevice), wake on magic packet $($w.WakeOnMagicPacket), wake on pattern $($w.WakeOnPattern)" }catch{}
    try{ $o+='   Advanced properties:'; $o+=Insp-Tbl (Get-NetAdapterAdvancedProperty -Name $a.Name -ErrorAction Stop | Select-Object DisplayName,DisplayValue) }catch{}
    try{ $o+='   Bindings:'; $o+=Insp-Tbl (Get-NetAdapterBinding -Name $a.Name -ErrorAction Stop | Select-Object DisplayName,Enabled) }catch{}
    $o+=''
  }
  try{ $o+='TCP settings:'; $o+=((netsh int tcp show global | Out-String).Trim()) }catch{}
  try{ $o+=''; $o+="Congestion provider: $((Get-NetTCPSetting -SettingName Internet -ErrorAction Stop).CongestionProvider)" }catch{}
  $o -join "`n"
}
function Insp-Input{
  $o=@('Mouse, keyboard and other input devices:'); 
  $o+=Insp-Tbl (Get-PnpDevice -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.Class -in 'Mouse','Keyboard','HIDClass' } | Select-Object Class,FriendlyName,Status,InstanceId)
  try{ $m=Get-ItemProperty 'HKCU:\Control Panel\Mouse'; $o+=''; $o+="Pointer speed $($m.MouseSensitivity), pointer precision (acceleration) $($m.MouseSpeed), thresholds $($m.MouseThreshold1)/$($m.MouseThreshold2), double-click speed $($m.DoubleClickSpeed), trails $($m.MouseTrails)" }catch{}
  try{ $k=Get-ItemProperty 'HKCU:\Control Panel\Keyboard'; $o+="Keyboard repeat delay $($k.KeyboardDelay) (0 shortest), repeat rate $($k.KeyboardSpeed) (31 fastest)" }catch{}
  try{ $o+="Sticky Keys flags $((Get-ItemProperty 'HKCU:\Control Panel\Accessibility\StickyKeys').Flags), Filter Keys $((Get-ItemProperty 'HKCU:\Control Panel\Accessibility\Keyboard Response').Flags), Toggle Keys $((Get-ItemProperty 'HKCU:\Control Panel\Accessibility\ToggleKeys').Flags)" }catch{}
  $o+='Polling rate and DPI are set in the mouse maker software, Windows cannot read them.'
  $o -join "`n"
}
function Insp-Gpu{
  $o=@(); foreach($v in @(Get-CimInstance Win32_VideoController)){ $o+="$($v.Name): driver $($v.DriverVersion) from $($v.DriverDate), $([Math]::Round($v.AdapterRAM/1GB,1)) GB reported, $($v.CurrentHorizontalResolution)x$($v.CurrentVerticalResolution) at $($v.CurrentRefreshRate) Hz, status $($v.Status)" }
  if(@(Get-CimInstance Win32_VideoController).Count -gt 1){ $o+='More than one graphics adapter: this is a hybrid graphics PC. Set the high performance GPU per game in Windows Graphics settings, the Game Booster does this for you.' }
  if(Get-Command nvidia-smi.exe -ErrorAction SilentlyContinue){ $o+=''; $o+='NVIDIA live data:'; $o+=((nvidia-smi --query-gpu=name,driver_version,temperature.gpu,utilization.gpu,clocks.gr,clocks.max.gr,power.draw,power.limit,power.max_limit,pstate,pcie.link.gen.current,pcie.link.gen.max,pcie.link.width.current,pcie.link.width.max --format=csv | Out-String).Trim()) }
  try{ $o+=''; $o+='Monitors:'; $o+=Insp-Tbl (Get-CimInstance -Namespace root\wmi -ClassName WmiMonitorID -ErrorAction Stop | Select-Object @{n='Monitor';e={(($_.UserFriendlyName | Where-Object { $_ }) | ForEach-Object { [char]$_ }) -join ''}},@{n='Maker';e={(($_.ManufacturerName | Where-Object { $_ }) | ForEach-Object { [char]$_ }) -join ''}},@{n='Made';e={$_.YearOfManufacture}}) }catch{}
  $o+=''; $o+='Check that your monitor runs at its highest refresh rate in Settings, System, Display, Advanced display.'
  $o -join "`n"
}
function Insp-System{
  $o=@(); $cs=Get-CimInstance Win32_ComputerSystem; $os=Get-CimInstance Win32_OperatingSystem
  $o+="Windows: $($os.Caption), build $($os.BuildNumber), $($os.OSArchitecture)"; $o+="PC: $($cs.Manufacturer) $($cs.Model)"
  $vm=($cs.Model -match 'Virtual|VMware|KVM|QEMU|HVM|Xen') -or ($cs.Manufacturer -match 'VMware|QEMU|Xen|innotek|Microsoft Corporation' -and $cs.Model -match 'Virtual')
  $o+="Virtual machine: $(if($vm){'yes'}else{'no'}), hypervisor present: $($cs.HypervisorPresent)"
  try{ $bat=@(Get-CimInstance Win32_Battery); $o+="Type: $(if($bat.Count){'laptop or tablet (battery found)'}else{'desktop'})" }catch{}
  try{ $dg=Get-CimInstance -ClassName Win32_DeviceGuard -Namespace root\Microsoft\Windows\DeviceGuard -ErrorAction Stop; $o+="Virtualization-based security running: $(if(@($dg.SecurityServicesRunning) -contains 1 -or @($dg.SecurityServicesRunning) -contains 2){'yes (Memory Integrity or Credential Guard, costs some gaming performance)'}else{'no'})" }catch{}
  $pend=@(); foreach($pk in 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending','HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired'){ if(Test-Path $pk){ $pend+=$pk.Split('\')[-1] } }
  try{ if((Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager' -Name PendingFileRenameOperations -ErrorAction Stop).PendingFileRenameOperations){ $pend+='PendingFileRenameOperations' } }catch{}
  $o+="Restart pending: $(if($pend.Count){'yes ('+($pend -join ', ')+')'}else{'no'})"
  $o+="Uptime: $([Math]::Round(((Get-Date)-$os.LastBootUpTime).TotalDays,1)) days"
  $o+="Secure Boot: $(try{ Confirm-SecureBootUEFI }catch{ 'not available' })"
  $o+=''; $o+='Per-program compatibility settings (Windows Graphics, DPI, fullscreen):'
  foreach($rk in 'HKCU:\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers','HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers'){ try{ $p=Get-ItemProperty $rk -ErrorAction Stop; foreach($n in $p.PSObject.Properties | Where-Object { $_.Name -notmatch '^PS' }){ $o+="  $($n.Name) : $($n.Value)" } }catch{} }
  $o+=''; $o+='Per-program graphics preference (0 default, 1 power saving, 2 high performance):'
  try{ $p=Get-ItemProperty 'HKCU:\Software\Microsoft\DirectX\UserGpuPreferences' -ErrorAction Stop; foreach($n in $p.PSObject.Properties | Where-Object { $_.Name -notmatch '^PS' }){ $o+="  $($n.Name) : $($n.Value)" } }catch{ $o+='  none set' }
  $o -join "`n"
}
function Insp-Shell{
  $o=@('Windows shell extensions that load in Explorer (each one slows the right-click menu and Explorer; remove only what you know):')
  try{ $p=Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Approved'; $o+=Insp-Tbl ($p.PSObject.Properties | Where-Object { $_.Name -notmatch '^PS' } | Select-Object @{n='CLSID';e={$_.Name}},@{n='Name';e={$_.Value}}) }catch{}
  $o+=''; try{ $o+='Blocked extensions:'; $o+=Insp-Tbl ((Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked' -ErrorAction Stop).PSObject.Properties | Where-Object { $_.Name -notmatch '^PS' } | Select-Object @{n='CLSID';e={$_.Name}}) }catch{ $o+='none' }
  $o -join "`n"
}
function Insp-Recent{
  $f="$AppDir\log.txt"; if(-not (Test-Path -LiteralPath $f)){ return 'No changes have been logged yet.' }
  "The last 60 entries of the Obsidian log:`n`n"+((Get-Content -LiteralPath $f -Tail 60) -join "`n")
}
'@
$DnsPre=@'
function Dns-Servers{ [ordered]@{ 'Cloudflare'=@('1.1.1.1','1.0.0.1'); 'Google'=@('8.8.8.8','8.8.4.4'); 'Quad9'=@('9.9.9.9','149.112.112.112'); 'OpenDNS'=@('208.67.222.222','208.67.220.220'); 'AdGuard'=@('94.140.14.14','94.140.15.15'); 'CleanBrowsing'=@('185.228.168.9','185.228.169.9') } }
function Dns-Time($ip){
  $names='microsoft.com','google.com','amazon.com','cloudflare.com','steampowered.com','epicgames.com','discord.com','twitch.tv','wikipedia.org','github.com'
  $t=@()
  foreach($n in $names){
    $sw=[Diagnostics.Stopwatch]::StartNew()
    try{ [void](Resolve-DnsName -Name $n -Server $ip -Type A -DnsOnly -QuickTimeout -ErrorAction Stop); $sw.Stop(); $t+=$sw.Elapsed.TotalMilliseconds }catch{}
  }
  if($t.Count -lt 5){ return $null }
  $s=@($t | Sort-Object)
  [pscustomobject]@{Ip=$ip;Ms=[Math]::Round($s[[int]($s.Count/2)],1);Fail=($names.Count-$t.Count)}
}
function Dns-Current{
  try{ foreach($x in @(Get-NetAdapter -Physical -ErrorAction Stop | Where-Object { $_.Status -eq 'Up' })){ $d=@((Get-DnsClientServerAddress -InterfaceIndex $x.ifIndex -AddressFamily IPv4 -ErrorAction Stop).ServerAddresses); if($d.Count){ return $d[0] } } }catch{}
  $null
}
function Dns-Measure{
  $res=@(); $sv=Dns-Servers
  foreach($k in $sv.Keys){ $r=Dns-Time $sv[$k][0]; if($r){ $res+=[pscustomobject]@{Name=$k;Ip=$r.Ip;Ms=$r.Ms;Fail=$r.Fail} } }
  $res | Sort-Object Ms
}
function Dns-Test{
  $res=@(Dns-Measure); $cur=Dns-Current; $o=@()
  if($cur){ $c=Dns-Time $cur; if($c){ $o+=('Your current DNS ({0}): {1} ms' -f $cur,$c.Ms) }else{ $o+="Your current DNS ($cur) did not answer reliably" } }
  $o+=''; $o+='Public DNS servers from fastest to slowest (median answer time):'
  foreach($r in $res){ $o+=('{0,-15} {1,-16} {2,7:N1} ms   failed lookups: {3}' -f $r.Name,$r.Ip,$r.Ms,$r.Fail) }
  if(-not $res.Count){ $o+='No public DNS server answered. Check your internet connection.' }
  $o -join "`n"
}
function Dns-Apply{
  $res=@(Dns-Measure); if(-not $res.Count){ return 'No public DNS server answered. Nothing was changed.' }
  $best=$res[0]; $cur=Dns-Current; $cm=$null
  if($cur){ $c=Dns-Time $cur; if($c){ $cm=$c.Ms } }
  if($cm -and $best.Ms -gt ($cm*0.9)){ return ('Your current DNS ({0}, {1} ms) is already about as fast as the best public one ({2}, {3} ms). Nothing was changed.' -f $cur,$cm,$best.Name,$best.Ms) }
  $bf="$AppDir\dns-backup.json"; $ad=@(Get-NetAdapter -Physical -ErrorAction Stop | Where-Object { $_.Status -eq 'Up' })
  if(-not (Test-Path -LiteralPath $bf)){
    $bk=@(); foreach($x in $ad){
      $auto=$true; try{ $ns=(Get-ItemProperty "HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\$($x.InterfaceGuid)" -ErrorAction Stop).NameServer; if($ns){ $auto=$false } }catch{}
      $bk+=[pscustomobject]@{Idx=[int]$x.ifIndex;Alias=[string]$x.Name;Auto=$auto;Servers=@((Get-DnsClientServerAddress -InterfaceIndex $x.ifIndex -AddressFamily IPv4).ServerAddresses)}
    }
    ConvertTo-Json -InputObject @($bk) -Depth 4 | Set-Content -LiteralPath $bf -Encoding UTF8
  }
  $sec=(Dns-Servers)[$best.Name][1]; $n=0
  foreach($x in $ad){ try{ Set-DnsClientServerAddress -InterfaceIndex $x.ifIndex -ServerAddresses @($best.Ip,$sec); $n++ }catch{} }
  Clear-DnsClientCache
  $m="DNS set to $($best.Name) ($($best.Ip), $($best.Ms) ms) on $n network adapter(s)."
  if($cm){ $m+=" Before: $cm ms." }
  $m+=' Use "Restore the original DNS" to undo.'
  $m
}
function Dns-Restore{
  $bf="$AppDir\dns-backup.json"
  if(-not (Test-Path -LiteralPath $bf)){ return 'There is no saved DNS setting. Nothing to restore.' }
  $n=0
  foreach($b in @(Get-Content -LiteralPath $bf -Raw | ConvertFrom-Json)){
    try{ if($b.Auto -or -not @($b.Servers).Count){ Set-DnsClientServerAddress -InterfaceIndex ([int]$b.Idx) -ResetServerAddresses }else{ Set-DnsClientServerAddress -InterfaceIndex ([int]$b.Idx) -ServerAddresses @($b.Servers) }; $n++ }catch{}
  }
  Remove-Item -LiteralPath $bf -Force -ErrorAction SilentlyContinue; Clear-DnsClientCache
  "Original DNS settings restored on $n adapter(s)."
}
'@
$TurboPre=@'
function Turbo-File{ "$AppDir\turbo.json" }
function Turbo-State{ try{ if(Test-Path -LiteralPath (Turbo-File)){ return (Get-Content -LiteralPath (Turbo-File) -Raw | ConvertFrom-Json) } }catch{}; $null }
function Turbo-Save($s){ $s | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath (Turbo-File) -Encoding UTF8 }
function Turbo-GameNames{
  $n=@('FortniteClient-Win64-Shipping','cs2','csgo','VALORANT-Win64-Shipping','RobloxPlayerBeta','Minecraft.Windows','GTA5','RDR2','eldenring','Cyberpunk2077','r5apex','r5apex_dx12','Overwatch','destiny2','RainbowSix','RainbowSix_Vulkan','cod','ModernWarfare','HaloInfinite','TslGame','Dota2','EscapeFromTarkov','RustClient','bg3','bg3_dx11','Palworld-Win64-Shipping','HogwartsLegacy','Warframe.x64','RocketLeague','Starfield','TheFinals','Marvel-Win64-Shipping','LeagueOfLegends','League of Legends')
  try{ $f="$AppDir\turbo-games.txt"; if(Test-Path -LiteralPath $f){ $n+=@(Get-Content -LiteralPath $f | ForEach-Object { $_.Trim() } | Where-Object { $_ }) } }catch{}
  $n
}
function Turbo-Reg($s,$k,$n,$v,$t){
  try{
    if(-not (Test-Path -LiteralPath $k)){ return $false }
    $done=@($s.Reg | Where-Object { $_.K -eq $k -and $_.N -eq $n }).Count
    if(-not $done){
      $cur=Get-ItemProperty -LiteralPath $k -Name $n -ErrorAction SilentlyContinue
      $ex=($null -ne $cur) -and ($null -ne $cur.$n)
      $old=$null; if($ex){ $old=$cur.$n }
      $s.Reg=@($s.Reg)+[pscustomobject]@{K=$k;N=$n;Old=$old;Ex=$ex;T=$t}
    }
    if($t -eq 'S'){ [void](New-ItemProperty -LiteralPath $k -Name $n -Value ([string]$v) -PropertyType String -Force) }else{ [void](New-ItemProperty -LiteralPath $k -Name $n -Value ([int]$v) -PropertyType DWord -Force) }
    return $true
  }catch{ return $false }
}
function Turbo-Power($s){
  $g='[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}'
  $cur=(powercfg /getactivescheme | Out-String)
  if($cur -match "($g)"){ $prev=$Matches[1] }else{ return 'Power plan: the active plan could not be read, skipped' }
  $new=(powercfg /duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 | Out-String)
  if($new -notmatch "($g)"){ $new=(powercfg /duplicatescheme 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c | Out-String) }
  if($new -match "($g)"){ $tmp=$Matches[1] }else{ return 'Power plan: no performance plan could be created, skipped' }
  $s.Plan=$prev; $s.Temp=$tmp
  [void](powercfg /changename $tmp 'Obsidian Turbo' 'Temporary plan made by Obsidian Optimizer, removed by TURBO OFF')
  $P='54533251-82be-4824-96c1-47b60b740d00'
  $set=@(
   @($P,'893dee8e-2bef-41e0-89c6-b55d0929964c',100),@($P,'bc5038f7-23e0-4960-96da-33abaf5935ec',100),@($P,'be337238-0d82-4146-a960-4f3749d470c7',2),
   @($P,'36687f9e-e3a5-4dbf-b1dc-15eb381c6863',0),@($P,'0cc5b647-c1df-4637-891a-dec35c318583',100),@($P,'465e1f50-b610-473a-ab58-00d1077dc418',2),@($P,'94d3a615-a899-4ac5-ae2b-e4d8f634367f',1),
   @('2a737441-1930-4402-8d77-b2bebba308a3','48e6b7a6-50f5-4782-a5d4-53bb8f07e226',0),@('2a737441-1930-4402-8d77-b2bebba308a3','d4e98f31-5ffe-4ce1-be31-1b38b384c009',0),
   @('501a4d13-42af-4429-9fd1-a8218c268e20','ee12f906-d277-404b-b6da-e5fa1a576df5',0),
   @('0012ee47-9041-4b5d-9b77-535fba8b1442','6738e2c4-e8a5-4a42-b16a-e040e769756e',0),
   @('238c9fa8-0aad-41ed-83f4-97be242c8f20','29f6c1db-86da-48c5-9fdb-f2b67b1f44da',0),@('238c9fa8-0aad-41ed-83f4-97be242c8f20','9d7815a6-7ee4-497e-8888-515a05f02364',0),
   @('7516b95f-f776-4464-8c53-06167f40cc99','3c0bc021-c8a8-4e07-a973-6b14cbcb2b7e',0),
   @('19cbb8fa-5279-450e-9fac-8a3d5fedd0c1','12bbebe6-58d6-4636-95bb-3217ef867c1a',0),
   @('5fb4938d-1ee8-4b0f-9a3c-5036b0ab995c','dd848b2a-8a5a-4451-9ae2-39cd41658f6c',2)
  )
  foreach($x in $set){ [void](powercfg /setacvalueindex $tmp $x[0] $x[1] $x[2] 2>$null); [void](powercfg /setdcvalueindex $tmp $x[0] $x[1] $x[2] 2>$null) }
  [void](powercfg /setactive $tmp)
  'Power plan: temporary Obsidian Turbo plan is active (CPU 100 percent, boost aggressive, no core parking, no USB, PCIe, disk or Wi-Fi power saving, never sleeps)'
}
function Turbo-Registry($s){
  $r=0
  $M='HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile'
  $list=@(
   @('HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR','AppCaptureEnabled',0,'D'),
   @('HKCU:\System\GameConfigStore','GameDVR_Enabled',0,'D'),
   @('HKCU:\Software\Microsoft\Windows\CurrentVersion\PushNotifications','ToastEnabled',0,'D'),
   @('HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize','EnableTransparency',0,'D'),
   @($M,'SystemResponsiveness',0,'D'),@($M,'NetworkThrottlingIndex',-1,'D'),
   @('HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl','Win32PrioritySeparation',38,'D'),
   @("$M\Tasks\Games",'GPU Priority',8,'D'),@("$M\Tasks\Games",'Priority',6,'D'),@("$M\Tasks\Games",'Scheduling Category','High','S'),@("$M\Tasks\Games",'SFIO Priority','High','S')
  )
  foreach($x in $list){ if(Turbo-Reg $s $x[0] $x[1] $x[2] $x[3]){ $r++ } }
  "Registry: $r live settings changed (game capture off, notifications off, transparency off, game scheduling high, network throttling off)"
}
function Turbo-Services($s){
  $list='SysMain','WSearch','DiagTrack','wuauserv','UsoSvc','BITS','DoSvc','Spooler','WerSvc','PcaSvc','MapsBroker','lfsvc','RetailDemo','Fax','TrkWks'
  $n=0
  foreach($x in $list){ try{ $sv=Get-Service -Name $x -ErrorAction Stop; if($sv.Status -eq 'Running' -and $sv.CanStop){ [void](sc.exe stop $x); $s.Services=@($s.Services)+$x; $n++ } }catch{} }
  "Services: $n background services stopped (search index, telemetry, updates, print spooler and more), TURBO OFF starts them again"
}
function Turbo-Games($s){
  $names=Turbo-GameNames
  $g=@(Get-Process -ErrorAction SilentlyContinue | Where-Object { $names -contains $_.ProcessName })
  foreach($p in $g){ try{ Turbo-Native; [void][OT2]::NoThrottle($p.Handle); $o=$p.PriorityClass; $st=$p.StartTime.Ticks; if($o -ne 'High'){ $p.PriorityClass='High'; $s.Prio=@($s.Prio)+[pscustomobject]@{Id=$p.Id;Start=$st;Prio=[string]$o} } }catch{} }
  if($g.Count){ 'Game: '+((@($g | ForEach-Object { $_.ProcessName } | Select-Object -Unique)) -join ', ')+' raised to high priority and Windows power throttling turned off for it' }else{ 'Game: no known game is running yet. Start it and press TURBO ON again to boost it (or use Auto Turbo)' }
}
function Turbo-Squeeze($s){
  $prot=@('System','Idle','Registry','smss','csrss','wininit','winlogon','services','lsass','svchost','dwm','explorer','fontdrvhost','audiodg','ctfmon','conhost','sihost','taskhostw','RuntimeBroker','ShellExperienceHost','StartMenuExperienceHost','SearchHost','TextInputHost','MemCompression','Memory Compression','nvcontainer','NVDisplay.Container','nvsphelper64','NVIDIA Share','AMDRSServ','RadeonSoftware','cncmd','Discord','Spotify','obs64','obs32','steam','steamwebhelper','steamservice','EasyAntiCheat','EasyAntiCheat_EOS','BEService','vgc','vgtray','FACEIT','faceitclient','powershell','pwsh','WindowsTerminal','MsMpEng','NisSrv','SecurityHealthService','SecurityHealthSystray','RTSS','RTSSHooksLoader64','MSIAfterburner','EpicGamesLauncher','Battle.net','Agent','RiotClientServices','RiotClientUx','RiotClientUxRender','upc','UbisoftConnect','EADesktop','EALauncher','GalaxyClient','Playnite.DesktopApp','lghub_agent','lghub','iCUE','GameBarPresenceWriter','XboxPcApp')
  $names=Turbo-GameNames; $sid=[Diagnostics.Process]::GetCurrentProcess().SessionId; $c=0
  foreach($p in @(Get-Process -ErrorAction SilentlyContinue)){
    try{
      if($p.Id -eq $PID -or $p.Id -le 4 -or $p.SessionId -ne $sid){ continue }
      if(($prot -contains $p.ProcessName) -or ($names -contains $p.ProcessName)){ continue }
      $o=$p.PriorityClass; if($o -ne 'Normal' -and $o -ne 'AboveNormal'){ continue }
      if(@($s.Prio | Where-Object { $_.Id -eq $p.Id }).Count){ continue }
      $st=$p.StartTime.Ticks; $p.PriorityClass='Idle'
      $s.Prio=@($s.Prio)+[pscustomobject]@{Id=$p.Id;Start=$st;Prio=[string]$o}; $c++
    }catch{}
  }
  "Background squeeze: $c running programs set to idle priority so every cycle goes to the game"
}
function Turbo-Native{
  if(-not ('OT.TM' -as [type])){ Add-Type -MemberDefinition '[DllImport("ntdll.dll")] public static extern int NtSetSystemInformation(int c,IntPtr i,int l); [DllImport("ntdll.dll")] public static extern int RtlAdjustPrivilege(int p,bool e,bool t,out bool o); [DllImport("psapi.dll")] public static extern bool EmptyWorkingSet(IntPtr h);' -Name TM -Namespace OT }
  if(-not ('OT2' -as [type])){ Add-Type -TypeDefinition 'using System;using System.Runtime.InteropServices;public static class OT2{ [StructLayout(LayoutKind.Sequential)] public struct PPT{public uint Version;public uint ControlMask;public uint StateMask;} [DllImport("kernel32.dll")] public static extern bool SetProcessInformation(IntPtr h,int c,ref PPT i,int s); [DllImport("ntdll.dll")] public static extern int NtSuspendProcess(IntPtr h); [DllImport("ntdll.dll")] public static extern int NtResumeProcess(IntPtr h); public static bool NoThrottle(IntPtr h){ PPT p=new PPT(); p.Version=1; p.ControlMask=1; p.StateMask=0; return SetProcessInformation(h,4,ref p,12); } }' }
}
function Turbo-Purge{
  Turbo-Native
  $o=$false; [void][OT.TM]::RtlAdjustPrivilege(31,$true,$false,[ref]$o)
  $b=[Runtime.InteropServices.Marshal]::AllocHGlobal(4); [Runtime.InteropServices.Marshal]::WriteInt32($b,4)
  $r=[OT.TM]::NtSetSystemInformation(80,$b,4); [Runtime.InteropServices.Marshal]::FreeHGlobal($b); $r
}
function Turbo-Guard($s){
  try{
    if($script:TurboGuardAt -and ((Get-Date)-$script:TurboGuardAt).TotalSeconds -lt 30){ return }
    $script:TurboGuardAt=Get-Date
    $m=Get-CimInstance Win32_PerfFormattedData_PerfOS_Memory -ErrorAction Stop
    $stand=[double]$m.StandbyCacheNormalPriorityBytes+[double]$m.StandbyCacheReserveBytes+[double]$m.StandbyCacheCoreBytes
    if([double]$m.FreeAndZeroPageListBytes -lt 1.2GB -and $stand -gt 2GB){ [void](Turbo-Purge) }
  }catch{}
}
function Turbo-Suspend($s){
  try{
    if(Test-Path -LiteralPath "$AppDir\turbo-nosuspend.flag"){ return 'Background apps: freezing is switched off' }
    Turbo-Native
    $names='chrome','msedge','firefox','brave','opera','vivaldi','OneDrive','Teams','ms-teams','Slack','Dropbox','GoogleDriveFS','WhatsApp','Telegram','CCXProcess','AdobeCollabSync','EpicWebHelper','GameBarPresenceWriter','GameBar','XboxPcApp'
    $sid=[Diagnostics.Process]::GetCurrentProcess().SessionId; $c=0; $have=@($s.Susp)
    foreach($p in @(Get-Process -ErrorAction SilentlyContinue | Where-Object { $names -contains $_.ProcessName -and $_.SessionId -eq $sid })){
      try{ if(@($have | Where-Object { $_.Id -eq $p.Id }).Count){ continue }; $st=$p.StartTime.Ticks; if([OT2]::NtSuspendProcess($p.Handle) -eq 0){ $have+=[pscustomobject]@{Id=$p.Id;Start=$st;Name=$p.ProcessName}; $c++ } }catch{}
    }
    if(-not $s.PSObject.Properties['Susp']){ Add-Member -InputObject $s -NotePropertyName Susp -NotePropertyValue @() }
    $s.Susp=$have
    "Background apps: $c browser, cloud and chat processes frozen until the game ends (they resume by themselves)"
  }catch{ 'Background apps: '+$_.Exception.Message }
}
function Turbo-ResumeStale{
  try{
    $s=Turbo-State
    if($s -and $s.Active -and @($s.Susp).Count){
      $names=Turbo-GameNames; if(@(Get-Process -ErrorAction SilentlyContinue | Where-Object { $names -contains $_.ProcessName }).Count){ return }
      Turbo-Native
      foreach($r in @($s.Susp)){ try{ $p=Get-Process -Id ([int]$r.Id) -ErrorAction Stop; if($p.StartTime.Ticks -eq [int64]$r.Start){ [void][OT2]::NtResumeProcess($p.Handle) } }catch{} }
      $s.Susp=@(); Turbo-Save $s
    }
  }catch{}
}
function Turbo-Step{
  $names=Turbo-GameNames
  $run=@(Get-Process -ErrorAction SilentlyContinue | Where-Object { $names -contains $_.ProcessName })
  $s=Turbo-State; $act=($s -and $s.Active)
  if($run.Count -and -not $act){ [void](Turbo-On $true) }
  elseif($run.Count -and $act){ $n=@($s.Prio).Count; [void](Turbo-Games $s); if(@($s.Prio).Count -ne $n){ Turbo-Save $s }; Turbo-Guard $s }
  elseif(-not $run.Count -and $act -and $s.Auto){ [void](Turbo-Off) }
}
function Turbo-Memory{
  try{
    Turbo-Native
    $o=$false; [void][OT.TM]::RtlAdjustPrivilege(31,$true,$false,[ref]$o)
    $b=[Runtime.InteropServices.Marshal]::AllocHGlobal(4); [Runtime.InteropServices.Marshal]::WriteInt32($b,4)
    $r=[OT.TM]::NtSetSystemInformation(80,$b,4); [Runtime.InteropServices.Marshal]::FreeHGlobal($b)
    $names=Turbo-GameNames; $w=0
    foreach($p in @(Get-Process -ErrorAction SilentlyContinue)){ try{ if($names -notcontains $p.ProcessName -and [OT.TM]::EmptyWorkingSet($p.Handle)){ $w++ } }catch{} }
    $f=[Math]::Round((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB,1)
    "Memory: standby list purged (code $r), $w working sets trimmed, $f GB free now"
  }catch{ 'Memory: '+$_.Exception.Message }
}
function Turbo-Timer($s){
  try{
    $f="$AppDir\obs-timer.ps1"
    $run=@(Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" -ErrorAction SilentlyContinue | Where-Object { $_.CommandLine -like '*obs-timer.ps1*' })
    if(-not $run.Count){
      Set-Content -LiteralPath $f -Encoding ASCII -Value @('Add-Type -MemberDefinition ''[DllImport("ntdll.dll")] public static extern int NtSetTimerResolution(uint d,bool s,out uint c);'' -Name T -Namespace O','$u=[uint32]0','[void][O.T]::NtSetTimerResolution(5000,$true,[ref]$u)','while($true){ Start-Sleep 3600 }')
      Start-Process powershell -WindowStyle Hidden -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-File',('"'+$f+'"')
      $s.Timer=$true
    }
    'Timer: system timer held at 0.5 ms for the smoothest frame pacing'
  }catch{ 'Timer: '+$_.Exception.Message }
}
function Turbo-Nvidia($s){
  try{
    if(-not (Get-Command nvidia-smi.exe -ErrorAction SilentlyContinue)){ return 'GPU: no NVIDIA driver tools found, GPU power and clock boost skipped' }
    $max=[int][double](@(nvidia-smi --query-gpu=power.max_limit --format=csv,noheader,nounits)[0].Trim())
    $cur=@(nvidia-smi --query-gpu=power.limit --format=csv,noheader,nounits)[0].Trim()
    $clk=[int][double](@(nvidia-smi --query-gpu=clocks.max.graphics --format=csv,noheader,nounits)[0].Trim())
    $s.NvPl=[string]$cur
    [void](nvidia-smi -pl $max); $r1=$LASTEXITCODE; if($r1 -ne 0){ $s.NvPl='' }
    [void](nvidia-smi -lgc "$clk,$clk"); $r2=$LASTEXITCODE; if($r2 -eq 0){ $s.NvLock=$true }
    "GPU: power limit $cur W to $max W (code $r1), clock locked at $clk MHz (code $r2)"
  }catch{ 'GPU: '+$_.Exception.Message }
}
function Turbo-On($auto=$false){
  $old=Turbo-State; $o=@()
  if($old -and $old.Active){
    $s=$old; $o+='Turbo was already on. Boosting games and background programs again.'
    $o+=Turbo-Games $s; $o+=Turbo-Squeeze $s; Turbo-Save $s
    return ($o -join "`n")
  }
  $s=[pscustomobject]@{Active=$true;Auto=[bool]$auto;Start=(Get-Date).ToString('o');Plan='';Temp='';Services=@();Prio=@();Susp=@();Reg=@();NvPl='';NvLock=$false;Timer=$false}
  Turbo-Save $s
  $o+=Turbo-Power $s; Turbo-Save $s
  $o+=Turbo-Registry $s; Turbo-Save $s
  $o+=Turbo-Services $s; Turbo-Save $s
  $o+=Turbo-Timer $s; Turbo-Save $s
  $o+=Turbo-Nvidia $s; Turbo-Save $s
  $o+=Turbo-Memory
  $o+=Turbo-Games $s
  $o+=Turbo-Squeeze $s
  $o+=Turbo-Suspend $s
  Turbo-Save $s
  [void](ipconfig /flushdns)
  $o+=''; $o+='TURBO IS ON. Everything above is undone by TURBO OFF (or automatically after a restart).'
  $o -join "`n"
}
function Turbo-Off{
  $s=Turbo-State
  if(-not $s -or -not $s.Active){ return 'Turbo is not on, nothing to restore.' }
  $o=@(); $n=0
  foreach($r in @($s.Prio)){ try{ $p=Get-Process -Id ([int]$r.Id) -ErrorAction Stop; if($p.StartTime.Ticks -eq [int64]$r.Start){ $p.PriorityClass=[string]$r.Prio; $n++ } }catch{} }
  $o+="Priorities: $n programs restored"
  $n=0; if(@($s.Susp).Count){ try{ Turbo-Native; foreach($r in @($s.Susp)){ try{ $p=Get-Process -Id ([int]$r.Id) -ErrorAction Stop; if($p.StartTime.Ticks -eq [int64]$r.Start){ [void][OT2]::NtResumeProcess($p.Handle); $n++ } }catch{} } }catch{} }; $o+="Background apps: $n frozen programs resumed"
  $n=0; foreach($x in @($s.Services)){ try{ [void](sc.exe start $x); $n++ }catch{} }
  $o+="Services: $n started again"
  $n=0
  foreach($r in @($s.Reg)){
    try{
      if($r.Ex){ if($r.T -eq 'S'){ [void](New-ItemProperty -LiteralPath $r.K -Name $r.N -Value ([string]$r.Old) -PropertyType String -Force) }else{ [void](New-ItemProperty -LiteralPath $r.K -Name $r.N -Value ([int]$r.Old) -PropertyType DWord -Force) } }
      else{ Remove-ItemProperty -LiteralPath $r.K -Name $r.N -ErrorAction SilentlyContinue }
      $n++
    }catch{}
  }
  $o+="Registry: $n settings restored"
  if($s.Plan){ [void](powercfg /setactive $s.Plan); if($LASTEXITCODE -ne 0){ [void](powercfg /setactive SCHEME_BALANCED) }; if($s.Temp){ [void](powercfg /delete $s.Temp) }; $o+='Power plan: your original plan is active again, the Turbo plan was removed' }
  if($s.NvLock){ [void](nvidia-smi -rgc); $o+='GPU: clock lock removed' }
  if($s.NvPl){ try{ [void](nvidia-smi -pl ([int][double]$s.NvPl)); $o+="GPU: power limit back to $($s.NvPl) W" }catch{} }
  if($s.Timer){ foreach($q in @(Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" -ErrorAction SilentlyContinue | Where-Object { $_.CommandLine -like '*obs-timer.ps1*' })){ Stop-Process -Id $q.ProcessId -Force -ErrorAction SilentlyContinue }; $o+='Timer: normal Windows timer again' }
  Remove-Item -LiteralPath (Turbo-File) -Force -ErrorAction SilentlyContinue
  $o+=''; $o+='TURBO IS OFF. Your PC is back to normal.'
  $o -join "`n"
}
function Turbo-Status{
  $s=Turbo-State
  if(-not $s -or -not $s.Active){ return 'Turbo is OFF. Your PC runs normally.' }
  $mode='manual'; if($s.Auto){ $mode='automatic, stops when the game closes' }
  "Turbo is ON since $($s.Start)`nMode: $mode`nTemporary power plan: $($s.Temp)`nServices stopped: $(@($s.Services).Count) ($(@($s.Services) -join ', '))`nPrograms with changed priority: $(@($s.Prio).Count)`nLive registry settings changed: $(@($s.Reg).Count)`nNVIDIA clock lock: $($s.NvLock)"
}
function Turbo-Recover{
  try{ $s=Turbo-State; if($s -and $s.Active){ $boot=(Get-CimInstance Win32_OperatingSystem).LastBootUpTime; if($boot -gt [datetime]$s.Start){ [void](Turbo-Off) } } }catch{}
}
function Turbo-Tick{
  try{
    if($global:AsyncBusy){ return }
    if(Test-Path -LiteralPath "$AppDir\turbo-bg.flag"){ return }
    $names=Turbo-GameNames
    $run=@(Get-Process -ErrorAction SilentlyContinue | Where-Object { $names -contains $_.ProcessName })
    $s=Turbo-State; $act=($s -and $s.Active)
    if($run.Count -and -not $act){ Run-Async 'Auto Turbo' 'Turbo-On $true' $true }
    elseif($run.Count -and $act){ if(-not $script:TurboNext -or (Get-Date) -gt $script:TurboNext){ $script:TurboNext=(Get-Date).AddSeconds(30); Run-Async 'Turbo step' 'Turbo-Step' $true } }
    elseif(-not $run.Count -and $act -and $s.Auto){ Run-Async 'Auto Turbo off' 'Turbo-Off' $true }
  }catch{}
}
'@
$HubPre=@'
function Hub-Install($name,$id,$url){
  if(-not $url){ $url='https://duckduckgo.com/?q='+[Uri]::EscapeDataString($name+' download') }
  $w=Get-Command winget.exe -ErrorAction SilentlyContinue
  if($id -and $w){
    $o=(& winget.exe install --id $id --exact --source winget --silent --accept-package-agreements --accept-source-agreements --disable-interactivity 2>&1 | Out-String)
    $rc=$LASTEXITCODE
    if($rc -eq 0 -or $o -match 'already installed|No available upgrade|No newer package'){ return "$name is installed (winget package $id)." }
    $why='winget could not install it'
  }elseif($id){ $why='winget is not available on this PC' }else{ $why='this program has no winget package' }
  Start-Process $url
  "$name : $why, so its official page was opened in your browser. $url"
}
'@
function Run-Async($title,$code,$quiet=$false){
  if($AsyncBusy){ Say 'Another tool is still running. Please wait for it to finish.'; return }
  $global:AsyncBusy=$true; Say "Running: $title (the window stays usable)..."; Progress 0.4
  $rs=[runspacefactory]::CreateRunspace(); $rs.Open(); $rs.SessionStateProxy.SetVariable('AppDir',$AppDir)
  $ps=[powershell]::Create(); $ps.Runspace=$rs; if($code -like 'Hub-Install*'){ $code=$HubPre+"`n"+$code }elseif($code -like 'Turbo-*'){ $code=$TurboPre+"`n"+$code }elseif($code -like 'Dns-*'){ $code=$DnsPre+"`n"+$code }elseif($code -like 'Insp-*'){ $code=$InspPre+"`n"+$code }elseif($code -like 'Wifi-*'){ $code=$DnsPre+"`n"+$WifiPre+"`n"+$code }; [void]$ps.AddScript($code); $h=$ps.BeginInvoke()
  $tm=New-Object System.Windows.Threading.DispatcherTimer; $tm.Interval=[TimeSpan]::FromMilliseconds(250)
  $tm.Add_Tick({
    if($h.IsCompleted){
      $tm.Stop()
      try{ $txt=((@($ps.EndInvoke($h)) | Out-String).Trim()); foreach($er in $ps.Streams.Error){ $txt+="`n[error] $($er.ToString())" } }catch{ $txt="Failed: $($_.Exception.Message)" }
      try{ $ps.Dispose(); $rs.Dispose() }catch{}
      $global:AsyncBusy=$false; Progress 1; Say "Finished: $title"; Wlog "TOOL $title"
      if(-not $txt){ $txt='No output.' }; if($quiet -and $txt -notmatch '\[error\]'){ Say "$title done" }else{ Show-Out $title $txt }
    }
  }.GetNewClosure())
  $tm.Start()
}
function Undo-All{
  $n=0
  foreach($t in @($Vis | Where-Object { $_.Type -ne 'A' -and $_.Cur })){
    try{ Do-Revert $t; $t.Cur=$false; $t.Want=$false; Profile-Set $t.Id $false; $n++ }catch{ Wlog "UNDO FAIL $($t.Id): $($_.Exception.Message)" }
  }
  $x=''
  try{ if((Turbo-Off) -match 'TURBO IS OFF'){ $x+=' Turbo Mode was switched off.' } }catch{}
  try{ $b=0; foreach($id in @((Boost-Db).Keys)){ if(-not (Boost-Running $id)){ [void](Boost-Restore $id); $b++ } }; if($b){ $x+=" $b boosted game(s) were restored." } }catch{}
  Refresh-NavCount; Update-Pending; if($Cat -ne 'Home'){ Show-Page $Cat }
  "Reverted $n tweaks.$x A restart is recommended."
}
# ---------------- startup manager and process manager
$CritRx='(?i)^(system|idle|registry|smss|csrss|wininit|winlogon|services|lsass|svchost|dwm|fontdrvhost|memory compression|powershell)$'
$MgrKind=''
function Get-StartupItems{
  $items=@()
  $defs=@(
    @{Hive='HKCU';Key='Software\Microsoft\Windows\CurrentVersion\Run';Appr='Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run';Label='Your account'},
    @{Hive='HKLM';Key='SOFTWARE\Microsoft\Windows\CurrentVersion\Run';Appr='SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run';Label='All users'},
    @{Hive='HKLM';Key='SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run';Appr='SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run32';Label='All users (32-bit)'})
  foreach($d in $defs){
    $k="$($d.Hive):\$($d.Key)"; if(-not (Test-Path -LiteralPath $k)){ continue }
    $p=Get-ItemProperty -LiteralPath $k
    foreach($v in $p.PSObject.Properties){ if($v.Name -like 'PS*'){ continue }; $items+=[pscustomobject]@{Name=$v.Name;Cmd=[string]$v.Value;Where=$d.Label;Appr="$($d.Hive):\$($d.Appr)";ApprName=$v.Name} }
  }
  foreach($f in @(@{P="$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup";H='HKCU';L='Startup folder (you)'},@{P="$env:ProgramData\Microsoft\Windows\Start Menu\Programs\StartUp";H='HKLM';L='Startup folder (all users)'})){
    if(Test-Path -LiteralPath $f.P){ Get-ChildItem -LiteralPath $f.P -File -Force | Where-Object { $_.Name -ne 'desktop.ini' } | ForEach-Object { $items+=[pscustomobject]@{Name=$_.BaseName;Cmd=$_.FullName;Where=$f.L;Appr="$($f.H):\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\StartupFolder";ApprName=$_.Name} } }
  }
  $items
}
function Startup-State($e){
  try{ $v=(Get-ItemProperty -LiteralPath $e.Appr -Name $e.ApprName -ErrorAction Stop).$($e.ApprName); if($v -is [byte[]] -and $v.Length -gt 0){ return (($v[0] -band 1) -eq 0) } }catch{}
  $true
}
function Startup-Set($e,$on){
  try{
    if(-not (Test-Path -LiteralPath $e.Appr)){ [void](New-Item -Path $e.Appr -Force) }
    if($on){ $b=[byte[]](2,0,0,0,0,0,0,0,0,0,0,0) }else{ $b=[byte[]](@(3,0,0,0)+[BitConverter]::GetBytes([DateTime]::Now.ToFileTime())) }
    Set-ItemProperty -LiteralPath $e.Appr -Name $e.ApprName -Value $b -Type Binary -ErrorAction Stop
    if($on){ $w='enabled' }else{ $w='disabled' }; Say "$($e.Name) is now $w at sign-in."; Wlog "STARTUP $($e.Name) -> $w"
  }catch{ Say "Could not change $($e.Name): $($_.Exception.Message)"; Mgr-Load 'Startup' }
}
$StartClick={ Startup-Set $this.Tag ([bool]$this.IsChecked) }
$PrioChange={ try{ $p=Get-Process -Id $this.Tag -ErrorAction Stop; $p.PriorityClass=[Diagnostics.ProcessPriorityClass]$this.SelectedItem; Say "Priority of $($p.ProcessName) set to $($this.SelectedItem)." }catch{ Say "Could not change priority: $($_.Exception.Message)" } }
$EndClick={
  $x=$this.Tag
  if($x.Name -match $CritRx -or $x.Id -eq $PID){ Say "$($x.Name) is protected and cannot be ended here."; return }
  if([Windows.MessageBox]::Show("End $($x.Name) (PID $($x.Id))? Unsaved work in it will be lost.",'Obsidian Optimizer','YesNo','Warning') -ne 'Yes'){ return }
  try{ Stop-Process -Id $x.Id -Force -ErrorAction Stop; Say "Ended $($x.Name)."; Wlog "ENDTASK $($x.Name) $($x.Id)"; Mgr-Load 'Processes' }catch{ Say "Could not end it: $($_.Exception.Message)" }
}
$BoostClick={ Boost-Click $this.Tag }
$RestoreClick={ Restore-Click $this.Tag }
function Boost-AddCustom{
  try{
    Add-Type -AssemblyName System.Windows.Forms
    $d=New-Object System.Windows.Forms.OpenFileDialog; $d.Filter='Programs (*.exe)|*.exe'; $d.Title='Choose the game program (.exe)'
    if($d.ShowDialog() -ne 'OK'){ return }
    $exe=$d.FileName; $nm=[IO.Path]::GetFileNameWithoutExtension($exe); $id='custom:'+$nm.ToLower()
    $msg="Give $nm the best Windows performance settings?`n`nThis sets it to run on your fastest GPU, turns off fullscreen optimizations for it and gives it high CPU and disk priority. No game files are changed, so the game looks the same.`n`nThe Restore button undoes everything."
    if([Windows.MessageBox]::Show($msg,'Obsidian Optimizer','YesNo','Question') -ne 'Yes'){ return }
    $db=Boost-Db; $rec=$db[$id]; $script:BoostLog=@(); $script:BDone=@{}
    if($rec){ $script:Ops=@($rec.Ops); $script:BDir=[string]$rec.Dir }else{ $script:Ops=@(); $script:BDir=Join-Path $BackRoot ('custom\'+$nm+'-'+(Get-Date -Format yyyyMMdd-HHmmss)); [void](New-Item $script:BDir -ItemType Directory -Force) }
    B-Exe $exe $true
    $db[$id]=@{Date=(Get-Date).ToString('yyyy-MM-dd HH:mm');Dir=$script:BDir;Ops=@($script:Ops);Name=$nm;Exe=$exe}; Boost-SaveDb $db
    Say "${nm}: priority and GPU settings applied."; Wlog "BOOST custom $id"
    Show-Out "$nm boosted" (($script:BoostLog -join "`n`n")+"`n`nUse Restore to undo it.")
    Mgr-Load 'Booster'
  }catch{ Say "Could not add the game: $($_.Exception.Message)" }
}
function Boost-Click($id){
  $g=@($GameList | Where-Object { $_.Id -eq $id })[0]; $custom=$false; if(-not $g){ $custom=$true; $rr=(Boost-Db)[$id]; $g=@{Id=$id;Name=[string]$rr.Name} }
  $run=Boost-Running $id
  if($run){ [void][Windows.MessageBox]::Show("Please close $($g.Name) first ($run is running), then press Boost again.",'Obsidian Optimizer','OK','Information'); return }
  if($custom){ $msg="Boost $($g.Name) again?`n`nThis sets the game to run on your fastest GPU, turns off fullscreen optimizations for it and gives it high CPU and disk priority. No game files are changed, so the game looks the same.`n`nThe Restore button undoes everything." }
  else{ $msg="Boost $($g.Name) for maximum performance?`n`nPOTATO MODE: this sets the lowest possible graphics and also lowers the game resolution to about 720p, edits the game's hidden config files and removes shadows, effects and detail. The game will look blurry and flat but run as fast as possible.`n`nWindows is also set to run the game on your fastest GPU at high priority.`n`nYour original files are backed up and the Restore button undoes everything." }
  if([Windows.MessageBox]::Show($msg,'Obsidian Optimizer','YesNo','Warning') -ne 'Yes'){ return }
  try{
    Say "Boosting $($g.Name)..."; Progress 0.5; Flush
    $log=Boost-Core $id $false; Progress 1; Say "$($g.Name) is boosted."; Wlog "BOOST $id"
    Show-Out "$($g.Name) boosted" (($log -join "`n`n")+"`n`nStart the game and enjoy the extra FPS. You only need to do this once. Use Restore to go back.")
    Mgr-Load 'Booster'
    if(-not (Test-Path -LiteralPath "$AppDir\turbo-bg.flag")){ $q=[Windows.MessageBox]::Show("The config changes are done. The biggest real gain comes from Turbo running while you play: high priority, power throttling off for the game, background apps frozen, RAM purge, max power plan, 0.5 ms timer, GPU boost.`n`nStart Turbo automatically whenever $($g.Name) runs, even when Obsidian is closed?",'Obsidian Optimizer','YesNo','Question'); if($q -eq 'Yes'){ try{ Install-TurboWatch }catch{ Say "Background Turbo failed: $($_.Exception.Message)" } } }
  }catch{ Say "Boost failed: $($_.Exception.Message)"; Wlog "BOOST FAIL $id : $($_.Exception.Message)"; Show-Out "$($g.Name) could not be boosted" $_.Exception.Message }
}
function Restore-Click($id){
  $g=@($GameList | Where-Object { $_.Id -eq $id })[0]; $custom=$false; if(-not $g){ $custom=$true; $rr=(Boost-Db)[$id]; $g=@{Id=$id;Name=[string]$rr.Name} }
  $run=Boost-Running $id; if($run){ [void][Windows.MessageBox]::Show("Please close $($g.Name) first ($run is running).",'Obsidian Optimizer','OK','Information'); return }
  if([Windows.MessageBox]::Show("Restore the original settings of $($g.Name)?",'Obsidian Optimizer','YesNo','Question') -ne 'Yes'){ return }
  try{ $n=Boost-Restore $id; Say "$($g.Name): $n changes restored."; Wlog "BOOST restored $id"; Mgr-Load 'Booster' }catch{ Say "Restore failed: $($_.Exception.Message)" }
}
function Mgr-Card($name,$desc,$cat,$ctl,$i){
  $c=[Windows.Markup.XamlReader]::Parse($CardX)
  $c.FindName('N').Text=$name; $c.FindName('D').Text=$desc; $c.FindName('K').Text=$cat; $c.FindName('I').Text=(Gly $script:MgrKind)
  $c.FindName('Slot').Content=$ctl; [void]$MgrList.Children.Add($c); Animate-In $c $i
}
function Mgr-Load($kind){
  $script:MgrKind=$kind; $MgrList.Children.Clear(); $i=0
  if($kind -eq 'Startup'){
    $items=@(Get-StartupItems | Sort-Object Name)
    $MgrInfo.Text="$($items.Count) startup entries. Switch one off to stop it starting with Windows."
    foreach($e in $items){
      $tb=New-Object Windows.Controls.Primitives.ToggleButton; $tb.Style=$Win.FindResource('Sw'); $tb.IsChecked=(Startup-State $e); $tb.Tag=$e; $tb.Add_Click($StartClick)
      $cmd=$e.Cmd; if($cmd.Length -gt 110){ $cmd=$cmd.Substring(0,110)+'...' }
      Mgr-Card $e.Name $cmd $e.Where $tb $i; $i++
    }
  }elseif($kind -eq 'Booster'){
    $MgrInfo.Text='12 supported games plus any game you add. Boost = potato graphics config + GPU, priority and launch options. Play with Turbo = starts the game and a real runtime boost: high priority, no power throttling, background apps frozen, RAM purge, max power plan, 0.5 ms timer. Close the game before boosting. Restore brings back the originals.'
    $db=Boost-Db
    foreach($g in $GameList){
      $info=Find-Game $g.Id; $rec=$db[$g.Id]; $sp=New-Object Windows.Controls.StackPanel; $sp.Orientation='Horizontal'
      if($info.Found){
        $bt=New-Object Windows.Controls.Button; $bt.Style=$Win.FindResource('Btn'); $bt.Tag=$g.Id; $bt.Content=$(if($rec){ 'Boost again' }else{ 'Boost' }); $bt.Background=(Brush '#2f6fed'); $bt.Add_Click($BoostClick); [void]$sp.Children.Add($bt)
        if($PlayMap.ContainsKey($g.Id)){ $pb=New-Object Windows.Controls.Button; $pb.Style=$Win.FindResource('Btn'); $pb.Tag=$g.Id; $pb.Content='Play with Turbo'; $pb.Background=(Brush '#1b5d7a'); $pb.Add_Click({ Boost-Play $this.Tag }); [void]$sp.Children.Insert(0,$pb) }
        if($rec){ $br=New-Object Windows.Controls.Button; $br.Style=$Win.FindResource('Btn'); $br.Tag=$g.Id; $br.Content='Restore'; $br.Add_Click($RestoreClick); [void]$sp.Children.Add($br) }
        $desc=$info.Info; if($rec){ $desc="Boosted on $($rec.Date)   |   $desc" }
      }else{ $desc='Not found on this PC'; $tb=New-Object Windows.Controls.TextBlock; $tb.Text='Not installed'; $tb.Foreground=(Brush '#666666'); $tb.FontSize=11.5; [void]$sp.Children.Add($tb) }
      Mgr-Card $g.Name $desc $g.Store $sp $i; $i++
    }
    foreach($ck in @($db.Keys | Where-Object { [string]$_ -like 'custom:*' })){
      $rec=$db[$ck]; $sp=New-Object Windows.Controls.StackPanel; $sp.Orientation='Horizontal'
      $bt=New-Object Windows.Controls.Button; $bt.Style=$Win.FindResource('Btn'); $bt.Tag=$ck; $bt.Content='Boost again'; $bt.Background=(Brush '#2f6fed'); $bt.Add_Click($BoostClick); [void]$sp.Children.Add($bt)
      $br=New-Object Windows.Controls.Button; $br.Style=$Win.FindResource('Btn'); $br.Tag=$ck; $br.Content='Restore'; $br.Add_Click($RestoreClick); [void]$sp.Children.Add($br)
      Mgr-Card ([string]$rec.Name) ("Boosted on $($rec.Date)   |   $($rec.Exe)") 'Your game' $sp $i; $i++
    }
  }else{
    $procs=@(Get-Process | Where-Object { $_.Id -gt 4 } | Sort-Object WorkingSet64 -Descending | Select-Object -First 45)
    $MgrInfo.Text="Top $($procs.Count) processes by memory."
    foreach($p in $procs){
      $sp=New-Object Windows.Controls.StackPanel; $sp.Orientation='Horizontal'
      $cb=New-Object Windows.Controls.ComboBox; $cb.Style=$Win.FindResource('Cb'); $cb.Width=130; $cb.Height=30; $cb.FontSize=11.5; $cb.Tag=$p.Id
      foreach($n in 'Idle','BelowNormal','Normal','AboveNormal','High'){ [void]$cb.Items.Add($n) }
      $pc=''; try{ $pc=[string]$p.PriorityClass }catch{}
      if($cb.Items.Contains($pc)){ $cb.SelectedItem=$pc }else{ $cb.IsEnabled=$false }
      $cb.Add_SelectionChanged($PrioChange)
      $bt=New-Object Windows.Controls.Button; $bt.Style=$Win.FindResource('Btn'); $bt.Content='End task'; $bt.Tag=@{Id=$p.Id;Name=$p.ProcessName}; $bt.Add_Click($EndClick)
      [void]$sp.Children.Add($cb); [void]$sp.Children.Add($bt)
      Mgr-Card ("$($p.ProcessName)  (PID $($p.Id))") ('{0:N0} MB RAM | {1} threads | priority {2}' -f ($p.WorkingSet64/1MB),$p.Threads.Count,$pc) 'Process' $sp $i; $i++
    }
  }
}
# ================= STARTUP MANAGER (scan, classify, group, change, verify, undo) =================
$StartScanCode=@'
$ErrorActionPreference='SilentlyContinue'
if($null -eq $AllSvc){ $AllSvc=$false }
$vc=@{}
function ExpandP($s){ [Environment]::ExpandEnvironmentVariables([string]$s) }
function FI($p){
  if(-not $p){ return @{C='';P='';D='';E=$false} }
  if($vc.ContainsKey($p)){ return $vc[$p] }
  $r=@{C='';P='';D='';E=$false}
  try{ if(Test-Path -LiteralPath $p -PathType Leaf){ $v=[Diagnostics.FileVersionInfo]::GetVersionInfo($p); $r=@{C=[string]$v.CompanyName;P=[string]$v.ProductName;D=[string]$v.FileDescription;E=$true} } }catch{}
  $vc[$p]=$r; $r
}
function ExeOf($cmd){
  if(-not $cmd){ return $null }
  $c=(ExpandP $cmd).Trim(); $p=$null
  $m=[regex]::Match($c,'^"([^"]+)"')
  if($m.Success){ $p=$m.Groups[1].Value }
  else{
    $m=[regex]::Match($c,'^([A-Za-z]:\\.*?\.(?:exe|bat|cmd|com|lnk|msc|cpl|scr))(?=\s|$)','IgnoreCase')
    if($m.Success){ $p=$m.Groups[1].Value }else{ $m=[regex]::Match($c,'^(\S+)'); if($m.Success){ $p=$m.Groups[1].Value } }
  }
  if(-not $p){ return $null }
  $p=$p.Trim('"')
  if(-not [IO.Path]::IsPathRooted($p)){
    foreach($d in @("$env:SystemRoot\System32","$env:SystemRoot")){ foreach($e in @('','.exe')){ $t=Join-Path $d ($p+$e); if(Test-Path -LiteralPath $t -PathType Leaf){ return $t } } }
  }
  $p
}
function Appr($path,$name){
  try{ $v=(Get-ItemProperty -LiteralPath $path -Name $name -ErrorAction Stop).$name; if($v -is [byte[]] -and $v.Length -gt 0){ return (($v[0] -band 1) -eq 0) } }catch{}
  $true
}
$out=New-Object System.Collections.ArrayList
function AddE($mech,$loc,$name,$cmd,$exe,$enabled,$extra,$pub){
  $f=FI $exe; if(-not $pub){ $pub=$f.C }
  [void]$out.Add([pscustomobject]@{Id="$mech|$loc|$name";Mech=$mech;Loc=$loc;Name=$name;Cmd=[string]$cmd;Exe=$exe;Pub=[string]$pub;Prod=[string]$f.P;Desc=[string]$f.D;Exists=[bool]$f.E;Enabled=[bool]$enabled;Extra=$extra})
}
$recSvc=@{}; foreach($n in @($RecSvc)){ if($n){ $recSvc[[string]$n]=1 } }
$recTask=@{}; foreach($n in @($RecTasks)){ if($n){ $recTask[[string]$n]=1 } }
# ---- registry Run, RunOnce and policy Run
$skip='PSPath','PSParentPath','PSChildName','PSDrive','PSProvider'
$runs=@(
 @{M='Run';L='HKCU Run';K='HKCU:\Software\Microsoft\Windows\CurrentVersion\Run';A='HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run'},
 @{M='Run';L='HKLM Run';K='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run';A='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run'},
 @{M='Run';L='HKLM Run (32-bit)';K='HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run';A='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run32'},
 @{M='RunOnce';L='HKCU RunOnce';K='HKCU:\Software\Microsoft\Windows\CurrentVersion\RunOnce';A=''},
 @{M='RunOnce';L='HKLM RunOnce';K='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce';A=''},
 @{M='PolicyRun';L='HKCU policy Run';K='HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer\Run';A=''},
 @{M='PolicyRun';L='HKLM policy Run';K='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer\Run';A=''})
foreach($r in $runs){
  if(-not (Test-Path -LiteralPath $r.K)){ continue }
  $p=Get-ItemProperty -LiteralPath $r.K
  foreach($v in $p.PSObject.Properties){
    if($skip -contains $v.Name){ continue }
    $cmd=[string]$v.Value; $en=$true; if($r.A){ $en=Appr $r.A $v.Name }
    AddE $r.M $r.L $v.Name $cmd (ExeOf $cmd) $en @{Key=$r.K;Value=$v.Name;Appr=$r.A} $null
  }
}
# ---- startup folders
$sh=$null; try{ $sh=New-Object -ComObject WScript.Shell }catch{}
foreach($f in @(@{P="$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup";A='HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\StartupFolder';L='Startup folder (you)'},@{P="$env:ProgramData\Microsoft\Windows\Start Menu\Programs\StartUp";A='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\StartupFolder';L='Startup folder (all users)'})){
  if(-not (Test-Path -LiteralPath $f.P)){ continue }
  foreach($i in (Get-ChildItem -LiteralPath $f.P -File -Force)){
    if($i.Name -eq 'desktop.ini'){ continue }
    $t=$i.FullName; $cmd=$i.FullName
    if($i.Extension -eq '.lnk' -and $sh){ try{ $l=$sh.CreateShortcut($i.FullName); $t=$l.TargetPath; $cmd=(($l.TargetPath+' '+$l.Arguments).Trim()) }catch{} }
    AddE 'Folder' $f.L $i.Name $cmd $t (Appr $f.A $i.Name) @{File=$i.FullName;Appr=$f.A;Value=$i.Name} $null
  }
}
# ---- services (automatic ones, manual ones that are running, and ones this tool disabled)
foreach($s in (Get-CimInstance Win32_Service)){
  $sm=[string]$s.StartMode
  $keep=($AllSvc -eq $true) -or ($sm -eq 'Auto') -or ($sm -eq 'Manual' -and [string]$s.State -eq 'Running') -or ($sm -eq 'Disabled' -and $recSvc.ContainsKey([string]$s.Name))
  if(-not $keep){ continue }
  $cmd=[string]$s.PathName; $exe=ExeOf $cmd
  if($exe -and [IO.Path]::GetFileName($exe) -ieq 'svchost.exe'){
    $sk="HKLM:\SYSTEM\CurrentControlSet\Services\$($s.Name)"; $dll=(Get-ItemProperty -LiteralPath "$sk\Parameters").ServiceDll; if(-not $dll){ $dll=(Get-ItemProperty -LiteralPath $sk).ServiceDll }
    if($dll){ $exe=ExpandP $dll }
  }
  $lbl="Service ($sm"; if($s.DelayedAutoStart){ $lbl+=', delayed' }; $lbl+=')'
  AddE 'Service' $lbl ([string]$s.Name) $cmd $exe ($sm -ne 'Disabled') @{Svc=[string]$s.Name;Display=[string]$s.DisplayName;StartMode=$sm;State=[string]$s.State;Pid=[int]$s.ProcessId;Account=[string]$s.StartName} $null
}
# ---- scheduled tasks that run at startup or sign-in
foreach($t in (Get-ScheduledTask)){
  $trig=@($t.Triggers | Where-Object { $_.CimClass.CimClassName -eq 'MSFT_TaskBootTrigger' -or $_.CimClass.CimClassName -eq 'MSFT_TaskLogonTrigger' })
  $path=[string]$t.TaskPath+[string]$t.TaskName; $disabled=([string]$t.State -eq 'Disabled'); $isMs=([string]$t.TaskPath).StartsWith('\Microsoft\')
  $anyTrig=@($t.Triggers).Count
  if($trig.Count -eq 0 -and ($isMs -or $anyTrig -eq 0)){ continue }
  if($disabled -and -not $recTask.ContainsKey($path) -and ([string]$t.TaskPath).StartsWith('\Microsoft\Windows\')){ continue }
  $act=@($t.Actions)[0]; $cmd=''; $exe=$null
  if($act){ $cmd=(([string]$act.Execute+' '+[string]$act.Arguments).Trim()); $exe=ExeOf ([string]$act.Execute) }
  $boot=@($trig | Where-Object { $_.CimClass.CimClassName -eq 'MSFT_TaskBootTrigger' }).Count
  if($boot){ $lbl='Scheduled task (at startup)' }elseif($trig.Count){ $lbl='Scheduled task (at sign-in)' }else{ $lbl='Scheduled task (timed or event trigger)' }
  AddE 'Task' $lbl $path $cmd $exe (-not $disabled) @{Path=$path;State=[string]$t.State;User=[string]$t.Principal.UserId;Author=[string]$t.Author} $null
}
# ---- Store (packaged) app startup tasks
$pk=@{}; try{ foreach($a in (Get-AppxPackage -PackageTypeFilter Main)){ $pk[[string]$a.PackageFamilyName]=$a } }catch{}
$base='HKCU:\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppModel\SystemAppData'
if(Test-Path -LiteralPath $base){
  foreach($fam in (Get-ChildItem -LiteralPath $base)){
    foreach($tk in (Get-ChildItem -LiteralPath $fam.PSPath)){
      $st=(Get-ItemProperty -LiteralPath $tk.PSPath).State; if($null -eq $st){ continue }
      $a=$pk[[string]$fam.PSChildName]; $loc=''; $pub=''
      if($a){ $loc=[string]$a.InstallLocation; $pub=([string]$a.Publisher -replace '^CN=','' -replace ',.*$','') }
      $nm=([string]$fam.PSChildName -replace '_[^_]+$','')
      AddE 'Packaged' 'Store app startup task' $nm ($nm+' / '+$tk.PSChildName) $loc (([int]$st -eq 2) -or ([int]$st -eq 4)) @{Reg=[string]$tk.PSPath;Task=[string]$tk.PSChildName;Family=[string]$fam.PSChildName} $pub
    }
  }
}
# ---- core Windows start settings (shown read-only)
$wl='HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'
foreach($n in 'Shell','Userinit'){ $v=[string](Get-ItemProperty -LiteralPath $wl).$n; if($v){ AddE 'System' 'Windows sign-in' $n $v (ExeOf $v) $true @{Warn=$false} $null } }
$be=(Get-ItemProperty -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager').BootExecute; if($be){ AddE 'System' 'Boot-time program' 'BootExecute' (@($be) -join '; ') $null $true @{Warn=$false} $null }
$ai=[string](Get-ItemProperty -LiteralPath 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Windows').AppInit_DLLs; if($ai.Trim()){ AddE 'System' 'DLL injected into every program' 'AppInit_DLLs' $ai $null $true @{Warn=$true} $null }
$ifeo='HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options'
foreach($k in (Get-ChildItem -LiteralPath $ifeo)){ $d=[string](Get-ItemProperty -LiteralPath $k.PSPath).Debugger; if($d){ AddE 'System' 'Debugger hook' $k.PSChildName $d (ExeOf $d) $true @{Warn=$true} $null } }
# ---- what is running right now (measured, not estimated)
$ps=@{}
foreach($p in (Get-Process)){ $pa=$p.Path; if($pa){ $k=$pa.ToLower(); if(-not $ps.ContainsKey($k)){ $ps[$k]=@{N=0;M=0.0;C=0.0} }; $ps[$k].N++; $ps[$k].M+=[double]$p.WorkingSet64; $ps[$k].C+=[double]$p.CPU } }
[pscustomobject]@{Entries=@($out);Procs=$ps}
'@
$SCardX=@'
<Grid xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" Margin="0,0,8,8" Opacity="0">
 <Grid.RenderTransform><TranslateTransform Y="12"/></Grid.RenderTransform>
 <Border Background="Black" Opacity="0.3" CornerRadius="10" Margin="1,2,1,-2"/>
 <Border CornerRadius="10" Background="#181818" BorderBrush="#2a2a2a" BorderThickness="1" Padding="14,9">
  <Border.Triggers>
   <EventTrigger RoutedEvent="Mouse.MouseEnter"><BeginStoryboard><Storyboard><ColorAnimation Storyboard.TargetProperty="(Border.BorderBrush).(SolidColorBrush.Color)" To="#444444" Duration="0:0:0.15"/></Storyboard></BeginStoryboard></EventTrigger>
   <EventTrigger RoutedEvent="Mouse.MouseLeave"><BeginStoryboard><Storyboard><ColorAnimation Storyboard.TargetProperty="(Border.BorderBrush).(SolidColorBrush.Color)" To="#2a2a2a" Duration="0:0:0.2"/></Storyboard></BeginStoryboard></EventTrigger>
  </Border.Triggers>
  <StackPanel>
   <Grid><Grid.ColumnDefinitions><ColumnDefinition Width="Auto"/><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
    <Border Width="32" Height="32" CornerRadius="8" Background="#202020" BorderBrush="#2d2d2d" BorderThickness="1" Margin="0,0,12,0" VerticalAlignment="Center"><TextBlock x:Name="I" FontFamily="Segoe Fluent Icons, Segoe MDL2 Assets" FontSize="15" Foreground="#a0a0a0" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border>
    <StackPanel Grid.Column="1" VerticalAlignment="Center"><TextBlock x:Name="N" Foreground="#eceff4" FontSize="13" FontWeight="SemiBold" TextTrimming="CharacterEllipsis"/><TextBlock x:Name="D" Foreground="#8a8a8a" FontSize="11.5" Margin="0,2,12,0" TextTrimming="CharacterEllipsis"/></StackPanel>
    <Border x:Name="Bd" Grid.Column="2" CornerRadius="6" BorderThickness="1" Padding="8,2" Margin="0,0,10,0" VerticalAlignment="Center"><TextBlock x:Name="Bt" FontSize="10.5"/></Border>
    <Button x:Name="Dt" Grid.Column="3" Content="Details" Margin="0,0,10,0" VerticalAlignment="Center"/>
    <ContentPresenter x:Name="Slot" Grid.Column="4" VerticalAlignment="Center"/>
   </Grid>
   <StackPanel x:Name="Sub" Visibility="Collapsed" Margin="44,10,0,0"/>
  </StackPanel>
 </Border>
</Grid>
'@
$SRowX=@'
<Border xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" CornerRadius="8" Background="#141417" BorderBrush="#26272d" BorderThickness="1" Padding="12,8" Margin="0,0,0,6">
 <Grid><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
  <StackPanel VerticalAlignment="Center">
   <TextBlock x:Name="RN" Foreground="#e4e4e7" FontSize="12.5" FontWeight="SemiBold" TextTrimming="CharacterEllipsis"/>
   <TextBlock x:Name="R1" Foreground="#9a9a9a" FontSize="11" Margin="0,2,0,0" TextWrapping="Wrap"/>
   <TextBlock x:Name="R2" Foreground="#686872" FontSize="10.5" Margin="0,2,0,0" TextWrapping="Wrap"/>
  </StackPanel>
  <Border x:Name="RBd" Grid.Column="1" CornerRadius="6" BorderThickness="1" Padding="8,2" Margin="12,0,0,0" VerticalAlignment="Center"><TextBlock x:Name="RBt" FontSize="10.5"/></Border>
  <ContentPresenter x:Name="RSlot" Grid.Column="2" Margin="12,0,0,0" VerticalAlignment="Center"/>
 </Grid>
</Border>
'@
$SuData=$null; $SuCards=@{}; $SuQ=$null; $SuFillN=0; $SuT=$null; $StartBusy=$false; $SuExeGroups=@{}
$SuRecFile="$AppDir\startup-changes.json"; $SuBaseFile="$AppDir\startup-baseline.json"
$ClsRank=@{Safe=1;Optional=2;Advanced=3;Protected=4}
$ClsLabel=@{Safe='Safe to disable';Optional='Optional, your choice';Advanced='Advanced, risky';Protected='Essential Windows part'}
$ClsShort=@{Safe='Safe';Optional='Optional';Advanced='Advanced';Protected='Essential'}
$ClsFg=@{Safe='#8fc3a5';Optional='#9fb4dc';Advanced='#d3ad73';Protected='#9a9a9a'}
$ClsBd=@{Safe='#3d6b52';Optional='#444444';Advanced='#8a6a3a';Protected='#44444c'}
$SvcCoreRx='(?i)^(RpcSs|RpcEptMapper|DcomLaunch|LSM|SamSs|EventLog|EventSystem|Schedule|Winmgmt|ProfSvc|UserManager|CryptSvc|KeyIso|PlugPlay|DeviceInstall|DsmSvc|DeviceAssociationService|Power|Themes|SENS|gpsvc|BrokerInfrastructure|SystemEventsBroker|TimeBrokerSvc|StateRepository|CoreMessagingRegistrar|nsi|Dhcp|Dnscache|NlaSvc|netprofm|Netman|Wcmsvc|iphlpsvc|NcbService|LanmanWorkstation|LanmanServer|mpssvc|BFE|WlanSvc|WwanSvc|Audiosrv|AudioEndpointBuilder|bthserv|BthAvctpSvc|BluetoothUserService.*|WinDefend|WdNisSvc|Sense|SecurityHealthService|wscsvc|MDCoreSvc|AppXSvc|ClipSVC|WpnService|WpnUserService.*|CDPUserSvc.*|StorSvc|VaultSvc|Wcncsvc|WdiServiceHost|WdiSystemHost|DispBrokerDesktopSvc|FontCache|ShellHWDetection|TokenBroker|UserDataSvc.*|UnistoreSvc.*|CaptureService.*|NgcSvc|NgcCtnrSvc|webthreatdefsvc|webthreatdefusersvc.*|tiledatamodelsvc|WinHttpAutoProxySvc|SgrmBroker|RmSvc|SharedAccess|TabletInputService|TextInputManagementService|hidserv|WPDBusEnum|usbhub|WbioSrvc|vds|VSS|swprv|W32Time|PcaSvc|SysMain_|cbdhsvc.*|DevicesFlowUserSvc.*|OneSyncSvc.*|PimIndexMaintenanceSvc.*|InputService|CertPropSvc|ProfSvc|lmhosts_|Appinfo|AppIDSvc|BcastDVRUserService.*|camsvc|DiagTrack_)$'
$SecRx='(?i)avast|\bavg\b|kaspersky|norton|mcafee|bitdefender|malwarebytes|\beset\b|ekrn|sophos|crowdstrike|avira|trend micro|webroot|comodo|f-secure|panda security|sentinelone|windows defender|securityhealth|windows security'
$HwRx='(?i)nvidia|nvcontainer|nvdisplay|\bamd\b|radeon|igfx|intel\(r\)|intel corporation|realtek|\brtk|nahimic|dolby|qualcomm|mediatek|broadcom|synaptics|\belan\b|wacom|huion|logitech|lghub|razer|corsair|icue|steelseries|armoury|asus|\bmsi\b|dell|hp inc|lenovo|\bacer\b|samsung|killer|bluetooth|thunderbolt'
$VpnRx='(?i)vpn|openvpn|wireguard|nordvpn|proton|expressvpn|tailscale|zerotier|anyconnect|forti|globalprotect|teamviewer|anydesk|parsec|rustdesk|backblaze|veeam|acronis|syncthing|nextcloud|megasync|resilio|vmware|virtualbox|vbox|docker|hyper-v|wsl'
$UpdRx2='(?i)update|updater|autoupdate|crash ?(handler|reporter|pad)|jusched|jucheck|adobeipcbroker|ccxprocess|adobegcclient|adobearm|swupdate|softwareupdate'
$AppRx='(?i)spotify|discord|steam|epic ?games|\borigin\b|ea ?(desktop|app)|battle\.net|blizzard|uplay|ubisoft|\bgog\b|galaxyclient|riot|\bzoom\b|slack|dropbox|google ?drive|icloud|itunes|ipod|whatsapp|telegram|signal|utorrent|bittorrent|qbittorrent|\bvlc\b|winrar|7-?zip|ccleaner|opera|brave|vivaldi|chrome|firefox|streamlabs|medal|overwolf|adobe|acrobat|creative cloud|notion|evernote|lastpass|bitwarden|1password|keepass'
$UpdLike='(?i)update|updater|autoupdate|crash ?(handler|reporter|pad)|maintenance'
$ClsRules=@(
 @{M='Service';N='(?i)^(DiagTrack|dmwappushservice|WerSvc|wercplsupport|diagsvc|TroubleshootingSvc)$';C='Safe';W='Telemetry or error-reporting service. Windows works the same without it.'},
 @{M='Service';N='(?i)^(RetailDemo|Fax|MapsBroker|WMPNetworkSvc|PhoneSvc|wisvc|SEMgrSvc|AJRouter|WalletService|icssvc|WpcMonSvc|MixedRealityOpenXRSvc|perceptionsimulation|spectrum|SharedRealitySvc|DisplayEnhancementService|autotimesvc|SNMPTRAP|MSiSCSI|Wecsvc|NetTcpPortSharing|ALG|FDResPub|fdPHost|SSDPSRV|upnphost|lltdsvc|WebClient|WFDSConMgrSvc|RemoteRegistry|SCardSvr|ScDeviceEnum|SCPolicySvc|stisvc|CscService)$';C='Safe';W='Rarely used Windows feature. Safe to turn off if you do not use it.'},
 @{M='Service';N='(?i)^(TermService|SessionEnv|UmRdpService)$';C='Optional';W='Remote Desktop. Only needed if you connect to this PC remotely.'},
 @{M='Service';N='(?i)^(XblAuthManager|XblGameSave|XboxNetApiSvc|XboxGipSvc|GamingServices|GamingServicesNet)$';C='Optional';W='Used by Xbox and Game Pass features.'},
 @{M='Service';N='(?i)^lfsvc$';C='Optional';W='Location service. Some apps use your location.'},
 @{M='Service';N='(?i)^SysMain$';C='Optional';W='Preloads apps into memory. Helps hard drives, little effect on SSDs.'},
 @{M='Service';N='(?i)^WSearch$';C='Optional';W='Search indexing. Without it Start and Explorer search get slower.'},
 @{M='Service';N='(?i)^(Spooler|PrintNotify)$';C='Optional';W='Needed only if you print from this PC.'},
 @{M='Service';N='(?i)^CDPSvc$';C='Optional';W='Connected Devices Platform. Used for nearby sharing and phone linking.'},
 @{M='Service';N='(?i)^(DoSvc|UsoSvc|wuauserv|WaaSMedicSvc|BITS|TrustedInstaller|InstallService|sppsvc|LicenseManager)$';C='Protected';W='Part of Windows Update or licensing. Never changed by this tool.'},
 @{M='Service';N=$SvcCoreRx;C='Protected';W='Essential Windows service. Other parts of Windows depend on it.'},
 @{M='Task';N='(?i)^\\Microsoft\\Windows\\(Application Experience\\(Microsoft Compatibility Appraiser|ProgramDataUpdater|StartupAppTask|PcaPatchDbTask|MareBackup)|Customer Experience Improvement Program\\|Feedback\\|Windows Error Reporting\\|Maps\\|DiskDiagnostic\\|Power Efficiency Diagnostics\\|NetTrace\\|WDI\\ResolutionHost|DiskFootprint\\|SettingSync\\|Work Folders\\|HelloFace\\|Mobile Broadband Accounts\\|RetailDemo\\|Location\\|Speech\\|Shell\\FamilySafety|CloudExperienceHost\\|DUSM\\|Flighting\\OneSettings\\|Management\\Provisioning\\Cellular|Registry\\RegIdleBackup|Windows Media Sharing\\)';C='Safe';W='Diagnostics, telemetry or optional-feature task. Windows works without it.'},
 @{M='Task';N='(?i)^\\Microsoft\\Windows\\';C='Protected';W='Windows maintenance or system task.'},
 @{M='Task';N='(?i)^\\Microsoft\\XblGameSave\\';C='Optional';W='Xbox cloud save task.'},
 @{M='Task';N='(?i)^\\Microsoft\\Office\\';C='Safe';W='Office telemetry or update task.'},
 @{M='*';R='(?i)securityhealth|windows security|windows defender|\\defender\\';C='Protected';W='Windows security component. Never changed by this tool.'},
 @{M='*';R='(?i)edgeupdate|MicrosoftEdgeUpdate|MicrosoftEdgeElevation';C='Safe';W='Edge update helper. Edge still works, but background security updates stop.'},
 @{M='*';R='(?i)onedrive';C='Optional';W='OneDrive sync. Turning it off stops automatic file sync until you open OneDrive.'},
 @{M='*';R='(?i)\bteams\b|msteams|skype';C='Optional';W='Chat and meeting app. It only needs to start with Windows for notifications.'},
 @{M='*';R='(?i)clicktorun|Office Automatic Updates|OfficeBackgroundTaskHandler';C='Safe';W='Office updater. Office still works.'},
 @{M='*';R='(?i)yourphone|phoneexperiencehost|crossdevice|phonelink';C='Optional';W='Phone Link helper. Only needed to link your phone.'},
 @{M='*';R='(?i)widgets|webexperience|cortana';C='Safe';W='Widgets or Cortana helper. Not needed for Windows to work.'},
 @{M='*';R='(?i)gamebar|xbox';C='Optional';W='Xbox or Game Bar helper.'},
 @{M='*';R='(?i)geforce experience|nvbackend|nvidia share|shadowplay|nvtray|nvidia app|nvcplui|radeon software|amdrsserv|startcn|startdvr|amd external events|amd crash defender|nvtelemetry|nvtmrep';C='Optional';W='Graphics software helper. The graphics driver itself keeps working without it.'},
 @{M='*';R=$SecRx;C='Advanced';W='Security software. Turning it off reduces your protection.'},
 @{M='*';R=$HwRx;C='Advanced';W='Hardware or driver helper (graphics, audio, network, input). Turning it off can break features.'},
 @{M='*';R=$VpnRx;C='Advanced';W='VPN, remote access, virtualization or backup tool. Other things may depend on it.'},
 @{M='*';R=$UpdRx2;C='Safe';W='Update checker or helper. The app still works, you only stop getting background updates.'},
 @{M='*';R=$AppRx;C='Optional';W='Popular app that opens by itself. Turning it off only stops it launching at sign-in.'})
function Classify-Entry($e){
  $nm=[string]$e.Name; $ex=[string]$e.Exe; $pub=[string]$e.Pub; $disp=''; if($e.Extra -and $e.Extra['Display']){ $disp=[string]$e.Extra['Display'] }
  if($e.Mech -eq 'System'){
    if($e.Extra['Warn']){ return @('Advanced','An unusual hook that can redirect or inject into other programs. Shown for your information, not managed by this tool.') }
    return @('Protected','Core Windows start setting. Changing it can stop Windows from starting.')
  }
  if($nm -match 'ObsidianOptimizerEnforce'){ return @('Protected','The background task of this optimizer that re-applies your tweaks.') }
  $txt="$nm $disp $ex $pub $($e.Cmd)"
  foreach($r in $ClsRules){
    if($r.M -ne '*' -and $e.Mech -ne $r.M){ continue }
    if($r.N){ if($nm -match $r.N){ return @($r.C,$r.W) } }
    elseif($txt -match $r.R){ return @($r.C,$r.W) }
  }
  $inWin=[bool]($ex -and $ex.StartsWith($env:SystemRoot,[StringComparison]::OrdinalIgnoreCase))
  if($inWin -and $pub -match 'Microsoft'){ return @('Protected','Microsoft system file inside the Windows folder.') }
  if($e.Mech -eq 'Service'){ return @('Advanced','Third-party service. I cannot tell what depends on it, so it is only changed if you decide to.') }
  if($e.Mech -eq 'Task'){ return @('Optional','Scheduled task of an installed program.') }
  if($e.Mech -eq 'RunOnce'){ return @('Optional','One-time entry. Windows removes it after it runs once.') }
  @('Optional','Third-party program that starts with Windows. Turning it off only stops it opening by itself.')
}
function Mech-Label($e){ switch($e.Mech){ 'Run'{'Registry Run entry'} 'RunOnce'{'Registry RunOnce entry'} 'PolicyRun'{'Policy Run entry'} 'Folder'{'Startup folder shortcut'} 'Service'{'Windows service'} 'Task'{'Scheduled task'} 'Packaged'{'Store app startup task'} 'System'{'Windows start setting'} default{[string]$e.Mech} } }
function Disp-Name($e){
  $n=[string]$e.Name
  if($e.Mech -eq 'Task'){ $n=$n.Substring($n.LastIndexOf('\')+1) }
  elseif($e.Mech -eq 'Service' -and $e.Extra['Display']){ $n=[string]$e.Extra['Display'] }
  elseif($e.Mech -eq 'Folder'){ $n=[IO.Path]::GetFileNameWithoutExtension($n) }
  elseif($e.Mech -eq 'Packaged'){ $n=($n -replace '^Microsoft\.','') }
  $n
}
$GenericVendors='(?i)^(Google|Microsoft|Adobe|Common Files|Intel|NVIDIA Corporation|NVIDIA|AMD|Apple|Mozilla|Oracle|Java|Realtek|Programs|Packages|Microsoft Shared)$'
function Get-Root($e){
  if($e.Mech -eq 'Packaged'){ return 'pkg:'+([string]$e.Name).ToLower() }
  $p=[string]$e.Exe; if(-not $p -or -not [IO.Path]::IsPathRooted($p)){ return '' }
  $pl=$p.ToLower()
  foreach($b in @("$env:LOCALAPPDATA\Programs",$env:ProgramFiles,${env:ProgramFiles(x86)},$env:ProgramData,$env:LOCALAPPDATA,$env:APPDATA)){
    if($b -and $pl.StartsWith($b.ToLower()+'\')){
      $rest=$p.Substring($b.Length+1).Split('\'); if($rest.Count -lt 2){ return '' }
      $n=1; if($rest[0] -match $GenericVendors -and $rest.Count -gt 2){ $n=2 }
      return ($b+'\'+(($rest[0..($n-1)]) -join '\')).ToLower()
    }
  }
  ''
}
function Norm-Pub($p){ $s=([string]$p).ToLower(); $s=[regex]::Replace($s,'[^a-z0-9 ]',' '); $s=[regex]::Replace($s,'\b(inc|llc|ltd|corporation|corp|co|gmbh|limited|ag|sa|the)\b',' '); ([regex]::Replace($s,'\s+',' ')).Trim() }
function Is-UpdGroup($g){ @($g.Members | Where-Object { $_.Name -notmatch $UpdLike -and ([string]$_.Exe) -notmatch $UpdLike }).Count -eq 0 }
function Build-Groups($entries){
  $map=[ordered]@{}
  foreach($e in $entries){
    $root=Get-Root $e; $e | Add-Member -NotePropertyName Root -NotePropertyValue $root -Force; $e | Add-Member -NotePropertyName Rel -NotePropertyValue '' -Force
    if($root){ $k=$root }elseif($e.Mech -eq 'System'){ $k='sys:'+$e.Name }else{ $k='single:'+$e.Id }
    if(-not $map.Contains($k)){ $map[$k]=New-Object System.Collections.ArrayList }; [void]$map[$k].Add($e)
  }
  $groups=@()
  foreach($k in $map.Keys){
    $ms=@($map[$k]); if($ms.Count -gt 1){ foreach($m in $ms){ if($k -like 'pkg:*'){ $m.Rel='same Store package' }else{ $m.Rel='same install folder' } } }
    $groups+=[pscustomobject]@{Key=$k;Members=$ms;Name='';Pub='';Class='Optional';On=$false;Lock=$false;Rank=2;Live='';Hint=''}
  }
  foreach($g in $groups){ foreach($m in $g.Members){ if($m.Pub){ $g.Pub=$m.Pub; break } } }
  $main=@($groups | Where-Object { -not (Is-UpdGroup $_) -and (Norm-Pub $_.Pub) })
  foreach($g in @($groups | Where-Object { Is-UpdGroup $_ })){
    $np=Norm-Pub $g.Pub; if(-not $np -or $np -match 'microsoft'){ continue }
    $cand=@($main | Where-Object { (Norm-Pub $_.Pub) -eq $np -and $_.Key -ne $g.Key })
    if($cand.Count -eq 1){ foreach($m in $g.Members){ $m.Rel="update helper of the same publisher ($($g.Pub))" }; $cand[0].Members=@($cand[0].Members)+@($g.Members); $g.Key='merged' }
    elseif($cand.Count -gt 1){ $g.Hint='Several apps share this publisher, so it was not linked automatically.' }
  }
  $groups=@($groups | Where-Object { $_.Key -ne 'merged' })
  foreach($g in $groups){
    $ord=@($g.Members | Sort-Object @{Expression={ switch($_.Mech){ 'Packaged'{0} 'Run'{1} 'Folder'{1} 'Service'{2} 'Task'{3} default{4} } }})
    $g.Members=$ord; $nm=''
    if($ord.Count -gt 1 -or $g.Key -like 'pkg:*'){ foreach($m in $ord){ if($m.Prod -and $m.Prod -notmatch 'Microsoft.? Windows|Operating System'){ $nm=$m.Prod; break } } }
    if(-not $nm){ $nm=Disp-Name $ord[0] }
    $g.Name=$nm
  }
  $groups
}
function Group-Calc($g,$procs){
  $mg=@($g.Members | Where-Object { $_.Manage }); $g.On=[bool](@($mg | Where-Object { $_.Enabled }).Count); $g.Lock=($mg.Count -eq 0)
  $rk=0; foreach($m in $mg){ $r=[int]$ClsRank[[string]$m.Class]; if($r -gt $rk){ $rk=$r } }; if($rk -eq 0){ $rk=4 }
  $g.Rank=$rk; $g.Class=@('Safe','Optional','Advanced','Protected')[$rk-1]
  $n=0; $mem=0.0; $cpu=0.0; $root=''; foreach($m in $g.Members){ if($m.Root -and $m.Root -notlike 'pkg:*'){ $root=$m.Root; break }; if($m.Mech -eq 'Packaged' -and $m.Exe){ $root=([string]$m.Exe).ToLower(); break } }
  foreach($k in @($procs.Keys)){
    $hit=$false
    if($root){ if($k.StartsWith($root+'\')){ $hit=$true } }
    else{ foreach($m in $g.Members){ if($m.Exe -and ([string]$m.Exe).ToLower() -eq $k){ $hit=$true; break } } }
    if($hit){ $n+=$procs[$k].N; $mem+=$procs[$k].M; $cpu+=$procs[$k].C }
  }
  if($n){ $g.Live=('running now: {0} process(es), {1:N0} MB RAM, {2:N0} s CPU' -f $n,($mem/1MB),$cpu) }else{ $g.Live='not running now' }
}
# ---------------- records (backup of every original setting) and undo
function Su-Records{ if(Test-Path -LiteralPath $SuRecFile){ try{ return @(Get-Content -LiteralPath $SuRecFile -Raw | ConvertFrom-Json) }catch{} }; @() }
function Su-SaveRecords($r){ try{ ConvertTo-Json -InputObject @($r) -Depth 6 | Set-Content -LiteralPath $SuRecFile -Encoding UTF8 }catch{ Wlog "Startup records: $($_.Exception.Message)" } }
function Su-DropRecs($ids){ $keep=@(Su-Records | Where-Object { $ids -notcontains $_.Id }); Su-SaveRecords $keep }
function Appr-Read($path,$name){ try{ $v=(Get-ItemProperty -LiteralPath $path -Name $name -ErrorAction Stop).$name; if($v -is [byte[]]){ return ,$v } }catch{}; $null }
function Appr-Enabled($path,$name){ $v=Appr-Read $path $name; if($v -and $v.Length -gt 0){ return (($v[0] -band 1) -eq 0) }; $true }
function Appr-Write($path,$name,[byte[]]$bytes){ if(-not (Test-Path -LiteralPath $path)){ [void](New-Item -Path $path -Force) }; Set-ItemProperty -LiteralPath $path -Name $name -Value $bytes -Type Binary -ErrorAction Stop }
function Su-State($e){
  $x=$e.Extra
  try{
    if($e.Mech -eq 'Run' -or $e.Mech -eq 'Folder'){ return (Appr-Enabled $x.Appr $x.Value) }
    if($e.Mech -eq 'RunOnce' -or $e.Mech -eq 'PolicyRun'){ return ($null -ne (RegGet $x.Key $x.Value)) }
    if($e.Mech -eq 'Service'){ $s=(Get-ItemProperty -LiteralPath "HKLM:\SYSTEM\CurrentControlSet\Services\$($x.Svc)" -ErrorAction Stop).Start; return ([int]$s -ne 4) }
    if($e.Mech -eq 'Task'){ $p=[string]$x.Path; $ix=$p.LastIndexOf('\'); $t=Get-ScheduledTask -TaskPath $p.Substring(0,$ix+1) -TaskName $p.Substring($ix+1) -ErrorAction Stop; return ([string]$t.State -ne 'Disabled') }
    if($e.Mech -eq 'Packaged'){ $s=(Get-ItemProperty -LiteralPath $x.Reg -ErrorAction Stop).State; return (([int]$s -eq 2) -or ([int]$s -eq 4)) }
  }catch{}
  $null
}
function New-Rec($e,$g,$rx){ @{Id=[Guid]::NewGuid().ToString('N');When=(Get-Date).ToString('yyyy-MM-dd HH:mm');GroupKey=[string]$g.Key;Group=[string]$g.Name;EntryId=[string]$e.Id;Mech=[string]$e.Mech;Name=[string]$e.Name;Loc=[string]$e.Loc;Exe=[string]$e.Exe;Root=[string]$e.Root;X=$rx} }
function Su-Disable($e,$g){
  $x=$e.Extra; $rx=@{}
  try{
    if($e.Mech -eq 'Run' -or $e.Mech -eq 'Folder'){
      $b=Appr-Read $x.Appr $x.Value; $bb=''; if($b){ $bb=[Convert]::ToBase64String($b) }
      $rx=@{Appr=[string]$x.Appr;Value=[string]$x.Value;Before=$bb}
      Appr-Write $x.Appr $x.Value ([byte[]](@(3,0,0,0)+[BitConverter]::GetBytes([DateTime]::Now.ToFileTime())))
    }elseif($e.Mech -eq 'RunOnce' -or $e.Mech -eq 'PolicyRun'){
      $k=[string]$x.Key; $kind=[string](Get-Item -LiteralPath $k -ErrorAction Stop).GetValueKind([string]$x.Value); $data=[string](RegGet $k $x.Value)
      $rx=@{Key=$k;Value=[string]$x.Value;Kind=$kind;Data=$data}; RegDelX $k $x.Value
    }elseif($e.Mech -eq 'Service'){
      $ip=Get-ItemProperty -LiteralPath "HKLM:\SYSTEM\CurrentControlSet\Services\$($x.Svc)" -ErrorAction Stop
      $rx=@{Svc=[string]$x.Svc;Start=[int]$ip.Start;Delayed=[int]$ip.DelayedAutostart}; SvcCfg $x.Svc 'disabled'; Stop-Service -Name $x.Svc -Force -ErrorAction SilentlyContinue
    }elseif($e.Mech -eq 'Task'){
      $rx=@{Path=[string]$x.Path;State=[string]$x.State}; TaskSet $x.Path $false
    }elseif($e.Mech -eq 'Packaged'){
      $bf=(Get-ItemProperty -LiteralPath $x.Reg -ErrorAction Stop).State; $rx=@{Reg=[string]$x.Reg;Before=[int]$bf}; Set-ItemProperty -LiteralPath $x.Reg -Name State -Value 1 -Type DWord -ErrorAction Stop
    }else{ return @{Ok=$false;Msg='This kind of entry is read-only.'} }
  }catch{ return @{Ok=$false;Msg=(([string]$_.Exception.Message) -replace '\s+',' ')} }
  $now=Su-State $e
  if($now -eq $true){ return @{Ok=$false;Msg='The change was written, but Windows still reports it as enabled.'} }
  if($null -eq $now){ return @{Ok=$true;Unverified=$true;Rec=(New-Rec $e $g $rx)} }
  @{Ok=$true;Rec=(New-Rec $e $g $rx)}
}
function Su-RestoreRec($r){
  $x=$r.X
  try{
    if($r.Mech -eq 'Run' -or $r.Mech -eq 'Folder'){
      if($x.Before){ Appr-Write $x.Appr $x.Value ([Convert]::FromBase64String([string]$x.Before)) }else{ Appr-Write $x.Appr $x.Value ([byte[]](2,0,0,0,0,0,0,0,0,0,0,0)) }
    }elseif($r.Mech -eq 'RunOnce' -or $r.Mech -eq 'PolicyRun'){ [void](New-ItemProperty -LiteralPath $x.Key -Name $x.Value -Value $x.Data -PropertyType ([string]$x.Kind) -Force -ErrorAction Stop)
    }elseif($r.Mech -eq 'Service'){
      $m='demand'; switch([int]$x.Start){ 0{$m='boot'} 1{$m='system'} 2{ if([int]$x.Delayed -eq 1){$m='delayed-auto'}else{$m='auto'} } 4{$m='disabled'} }; SvcCfg $x.Svc $m
    }elseif($r.Mech -eq 'Task'){ TaskSet $x.Path $true
    }elseif($r.Mech -eq 'Packaged'){ Set-ItemProperty -LiteralPath $x.Reg -Name State -Value ([int]$x.Before) -Type DWord -ErrorAction Stop }
  }catch{ return @{Ok=$false;Msg=(([string]$_.Exception.Message) -replace '\s+',' ')} }
  @{Ok=$true}
}
function Su-EnableEntry($e,$g){
  $recs=@(Su-Records | Where-Object { $_.EntryId -eq $e.Id })
  $x=$e.Extra
  if($recs.Count){ $res=Su-RestoreRec $recs[0]; if(-not $res.Ok){ return $res } }
  else{
    try{
      if($e.Mech -eq 'Run' -or $e.Mech -eq 'Folder'){ Appr-Write $x.Appr $x.Value ([byte[]](2,0,0,0,0,0,0,0,0,0,0,0)) }
      elseif($e.Mech -eq 'Service'){ SvcCfg $x.Svc 'demand' }
      elseif($e.Mech -eq 'Task'){ TaskSet $x.Path $true }
      elseif($e.Mech -eq 'Packaged'){ Set-ItemProperty -LiteralPath $x.Reg -Name State -Value 2 -Type DWord -ErrorAction Stop }
      else{ return @{Ok=$false;Msg='This entry cannot be re-enabled here.'} }
    }catch{ return @{Ok=$false;Msg=(([string]$_.Exception.Message) -replace '\s+',' ')} }
  }
  $now=Su-State $e
  if($now -eq $false){ return @{Ok=$false;Msg='The change was written, but Windows still reports it as disabled.'} }
  if($recs.Count){ Su-DropRecs @($recs | ForEach-Object { $_.Id }) }
  @{Ok=$true}
}
function Su-Plan($g){
  $do=@(); $keep=@()
  foreach($m in $g.Members){
    if(-not $m.Enabled){ continue }
    if(-not $m.Manage){ $keep+=@{E=$m;W="essential, protected. $($m.Why)"}; continue }
    if($m.Class -eq 'Advanced'){ $keep+=@{E=$m;W="advanced or risky, never changed automatically. $($m.Why)"}; continue }
    $ex=([string]$m.Exe).ToLower(); if($ex -and $SuExeGroups.ContainsKey($ex) -and $SuExeGroups[$ex].Count -gt 1){ $keep+=@{E=$m;W='the same program file is also used by another startup entry, so it may be shared'}; continue }
    $do+=$m
  }
  @{Do=$do;Keep=$keep}
}
function Su-Lines($arr,$max){ $a=@($arr); if($a.Count -le $max){ return ($a -join "`n") }; (($a[0..($max-1)]) -join "`n")+"`n...and $($a.Count-$max) more" }
function Su-CloseRoot($g){
  $root=''; foreach($m in $g.Members){ if($m.Root -and $m.Root -notlike 'pkg:*'){ $root=$m.Root; break } }
  if(-not $root -or $root.StartsWith($env:SystemRoot.ToLower())){ return 0 }
  $n=0; foreach($p in @(Get-Process)){ try{ $pa=$p.Path }catch{ $pa=$null }; if($pa -and $pa.ToLower().StartsWith($root+'\') -and $p.Id -ne $PID){ try{ Stop-Process -Id $p.Id -Force -ErrorAction Stop; $n++ }catch{} } }
  $n
}
function Su-GroupDisable($g){
  $plan=Su-Plan $g
  if($plan.Do.Count -eq 0){ $m="Nothing in $($g.Name) can be disabled safely right now."; if($plan.Keep.Count){ $m+="`n`nLeft alone:`n"+(Su-Lines @($plan.Keep | ForEach-Object { '- '+(Disp-Name $_.E)+': '+$_.W }) 8) }; [void][Windows.MessageBox]::Show($m,'Obsidian Optimizer','OK','Information'); return $false }
  $msg="Disable $($g.Name) and its startup chain?`n`nWill be disabled ($($plan.Do.Count)):`n"+(Su-Lines @($plan.Do | ForEach-Object { '- '+(Mech-Label $_)+': '+(Disp-Name $_) }) 9)
  if($plan.Keep.Count){ $msg+="`n`nWill NOT be touched ($($plan.Keep.Count)):`n"+(Su-Lines @($plan.Keep | ForEach-Object { '- '+(Disp-Name $_.E)+': '+$_.W }) 6) }
  $msg+="`n`nThe original settings are backed up so you can restore them."
  if([Windows.MessageBox]::Show($msg,'Obsidian Optimizer','YesNo','Question') -ne 'Yes'){ return $false }
  $ok=0; $unver=0; $bad=@(); $recs=@(Su-Records)
  foreach($m in $plan.Do){
    Say "Disabling $(Disp-Name $m)..."; Flush
    $r=Su-Disable $m $g
    if($r.Ok){ $recs+=$r.Rec; $m.Enabled=$false; $ok++; if($r.Unverified){ $unver++ }; Wlog "STARTUP disabled: $($m.Id)" }
    else{ $bad+="$(Disp-Name $m) ($(Mech-Label $m)): $($r.Msg)"; Wlog "STARTUP FAIL: $($m.Id): $($r.Msg)" }
  }
  Su-SaveRecords $recs; Group-Calc $g $SuData.Procs; Su-SaveBaseline
  $txt="Disabled and verified: $($ok-$unver) of $($plan.Do.Count)."
  if($unver){ $txt+="`nApplied but Windows could not confirm: $unver." }
  if($bad.Count){ $txt+="`n`nCould not be disabled ($($bad.Count)):`n"+($bad -join "`n") }
  if($plan.Keep.Count){ $txt+="`n`nLeft alone on purpose:`n"+(($plan.Keep | ForEach-Object { '- '+(Disp-Name $_.E)+': '+$_.W }) -join "`n") }
  $txt+="`n`nChanges are stored in the startup settings of Windows, so they stay after a restart. Use Verify after a restart to confirm that nothing came back."
  Say "$($g.Name): $ok disabled, $($bad.Count) failed."
  if($bad.Count -or $plan.Keep.Count -or $unver){ Show-Out "$($g.Name): startup chain" $txt }
  if($ok -and $g.Live -notlike 'not running*'){
    if([Windows.MessageBox]::Show("$($g.Name) is running right now. Close it now too?`n(It will not start again after a restart.)",'Obsidian Optimizer','YesNo','Question') -eq 'Yes'){ [void](Su-CloseRoot $g) }
  }
  $true
}
function Su-GroupEnable($g){
  $ok=0; $bad=@()
  foreach($m in $g.Members){
    if($m.Enabled -or -not $m.Manage){ continue }
    $r=Su-EnableEntry $m $g
    if($r.Ok){ $m.Enabled=$true; $ok++; Wlog "STARTUP enabled: $($m.Id)" }else{ $bad+="$(Disp-Name $m): $($r.Msg)" }
  }
  Group-Calc $g $SuData.Procs; Su-SaveBaseline
  Say "$($g.Name): $ok component(s) enabled again, $($bad.Count) failed."
  if($bad.Count){ Show-Out "$($g.Name): could not re-enable" ($bad -join "`n") }
  $bad.Count -eq 0
}
function Su-EntryToggle($e,$g,$on){
  if($on){
    $r=Su-EnableEntry $e $g
    if($r.Ok){ $e.Enabled=$true; Say "$(Disp-Name $e) enabled."; Wlog "STARTUP enabled: $($e.Id)" }else{ Show-Out 'Could not enable' $r.Msg; return $false }
  }else{
    if($e.Class -eq 'Advanced'){
      if([Windows.MessageBox]::Show("$(Disp-Name $e) is classified as ADVANCED / RISKY.`n`n$($e.Why)`n`nDisable it anyway? A backup is saved and you can restore it.",'Obsidian Optimizer','YesNo','Warning') -ne 'Yes'){ return $false }
    }
    $r=Su-Disable $e $g
    if($r.Ok){ $recs=@(Su-Records); $recs+=$r.Rec; Su-SaveRecords $recs; $e.Enabled=$false; Say "$(Disp-Name $e) disabled and verified."; Wlog "STARTUP disabled: $($e.Id)" }
    else{ Show-Out 'Could not disable' "$(Disp-Name $e): $($r.Msg)"; return $false }
  }
  Group-Calc $g $SuData.Procs; Su-SaveBaseline; $true
}
function Su-RestoreAll{
  $recs=@(Su-Records); if($recs.Count -eq 0){ [void][Windows.MessageBox]::Show('There is nothing to restore. This tool has not disabled any startup entries.','Obsidian Optimizer','OK','Information'); return }
  if([Windows.MessageBox]::Show("Restore all $($recs.Count) startup entries that this tool disabled?",'Obsidian Optimizer','YesNo','Question') -ne 'Yes'){ return }
  $ok=0; $bad=@(); $done=@()
  foreach($r in $recs){ $res=Su-RestoreRec $r; if($res.Ok){ $ok++; $done+=$r.Id }else{ $bad+="$($r.Name): $($res.Msg)" } }
  Su-DropRecs $done; Say "Restored $ok startup entries."; Wlog "STARTUP restored all: $ok"
  if($bad.Count){ Show-Out 'Some entries could not be restored' ($bad -join "`n") }
  Su-Load $true
}
# ---------------- baseline and verification after a restart
function Su-SaveBaseline{
  if(-not $SuData){ return }
  try{
    $recs=@(Su-Records)
    $dis=@($recs | ForEach-Object { @{GroupKey=[string]$_.GroupKey;Group=[string]$_.Group;EntryId=[string]$_.EntryId;Mech=[string]$_.Mech;Name=[string]$_.Name;Exe=[string]$_.Exe;Root=[string]$_.Root;Loc=[string]$_.Loc} })
    $st=@($SuData.Entries | ForEach-Object { @{Id=[string]$_.Id;Enabled=[bool]$_.Enabled} })
    $o=@{Time=(Get-Date).ToString('o');Boot=([DateTime]$BootTime).ToString('o');Disabled=$dis;States=$st}
    $o | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $SuBaseFile -Encoding UTF8
  }catch{ Wlog "Startup baseline: $($_.Exception.Message)" }
}
function Su-CheckBanner{
  $StartBanner.Visibility='Collapsed'
  try{
    if(-not (Test-Path -LiteralPath $SuBaseFile)){ return }
    $b=Get-Content -LiteralPath $SuBaseFile -Raw | ConvertFrom-Json; $bb=[DateTime]::Parse([string]$b.Boot)
    $n=@($b.Disabled).Count
    if($n -gt 0 -and ([DateTime]$BootTime) -gt $bb.AddMinutes(1)){ $StartBannerT.Text="Windows restarted since you disabled $n startup entries. Check whether anything came back."; $StartBanner.Visibility='Visible' }
  }catch{}
}
function Trace-Proc($p,$byId,$svcByPid,$entries,$procSvcPid){
  $ev=@(); $cand=@(); $conf='Unknown'
  $s=$svcByPid[[int]$p.ProcessId]
  if($s){ $ev+="It runs as the Windows service '$($s.Name)' (start type $($s.StartMode)). That service launched it."; $conf='Confirmed' }
  $chain=@(); $cur=$p
  for($i=0;$i -lt 4;$i++){ $par=$byId[[int]$cur.ParentProcessId]; if(-not $par){ break }; $chain+=("{0} (PID {1})" -f $par.Name,$par.ProcessId); $cur=$par }
  $par1=$byId[[int]$p.ParentProcessId]; $pn=''; if($par1){ $pn=([string]$par1.Name).ToLower() }
  if($chain.Count){ $ev+='Started by: '+($chain -join ' <- ') }else{ $ev+='Its parent process no longer exists, so it was started by something that has already exited (a launcher, updater or script).' }
  if($pn -eq 'services.exe'){ $ev+='Parent is the Service Control Manager, so a Windows service started it.' }
  elseif($pn -eq 'svchost.exe' -and $par1.ProcessId -eq $procSvcPid){ $ev+='Parent is the Task Scheduler host, so a scheduled task most likely started it.' }
  elseif($pn -eq 'taskhostw.exe' -or $pn -eq 'taskeng.exe'){ $ev+='Parent is a Task Scheduler host, so a scheduled task started it.' }
  elseif($pn -eq 'explorer.exe'){ $ev+='Parent is Explorer: a Run entry, startup folder shortcut, Store startup task or you opening it started it.' }
  elseif($pn -eq 'userinit.exe' -or $pn -eq 'winlogon.exe'){ $ev+='Parent is the Windows sign-in process.' }
  elseif($pn){ $ev+="Another program ($($par1.Name)) launched it." }
  $pp=([string]$p.ExecutablePath).ToLower()
  foreach($e in $entries){ if($e.Enabled -and $e.Exe -and (([string]$e.Exe).ToLower() -eq $pp)){ $cand+="$(Mech-Label $e): $(Disp-Name $e) [$($e.Loc)]" } }
  if($cand.Count){ $ev+='Enabled startup entries pointing at this program: '+($cand -join '; '); if($conf -ne 'Confirmed'){ $conf='Probable' } }
  else{ $ev+='No currently enabled startup entry points at this exact file.' }
  @{Conf=$conf;Ev=$ev}
}
function Su-VerifyReport($scan,$base){
  if(-not $scan){ Say 'Verification failed: the scan did not finish.'; return }
  $es=@($scan.Entries); foreach($e in $es){ $r=Classify-Entry $e; $e | Add-Member -NotePropertyName Class -NotePropertyValue $r[0] -Force }
  $byId=@{}; foreach($e in $es){ $byId[[string]$e.Id]=$e }
  $baseStates=@{}; foreach($s in @($base.States)){ $baseStates[[string]$s.Id]=[bool]$s.Enabled }
  $L=New-Object System.Collections.ArrayList
  $bootNow=([DateTime]$BootTime); $bb=[DateTime]::Parse([string]$base.Boot)
  if($bootNow -gt $bb.AddMinutes(1)){ [void]$L.Add("Windows restarted since the baseline (baseline boot $($bb.ToString('yyyy-MM-dd HH:mm')), current boot $($bootNow.ToString('yyyy-MM-dd HH:mm'))).") }
  else{ [void]$L.Add("No restart since the baseline was saved ($($bb.ToString('yyyy-MM-dd HH:mm'))). This compares the current state with that baseline, restart Windows for a real before/after check.") }
  [void]$L.Add('')
  $dis=@($base.Disabled); [void]$L.Add("1) STARTUP CONFIGURATION: $($dis.Count) entries were disabled by this tool")
  $re=@(); $gone=@(); $held=0
  foreach($d in $dis){
    $cur=$byId[[string]$d.EntryId]
    if(-not $cur){ if($d.Mech -eq 'RunOnce' -or $d.Mech -eq 'PolicyRun'){ $held++ }else{ $gone+="$($d.Name) [$($d.Loc)]" } }
    elseif($cur.Enabled){ $re+="$($d.Name) [$($d.Loc)] is ENABLED again" }
    else{ $held++ }
  }
  [void]$L.Add("   Still disabled: $held")
  if($re.Count){ [void]$L.Add("   Re-enabled by something else ($($re.Count)):"); foreach($x in $re){ [void]$L.Add("     - $x") } }
  if($gone.Count){ [void]$L.Add("   No longer present (uninstalled or replaced) ($($gone.Count)):"); foreach($x in $gone){ [void]$L.Add("     - $x") } }
  $new=@($es | Where-Object { -not $baseStates.ContainsKey([string]$_.Id) -and $_.Class -ne 'Protected' -and $_.Mech -ne 'System' })
  [void]$L.Add(''); [void]$L.Add("2) NEW STARTUP ENTRIES since the baseline: $($new.Count)")
  foreach($e in ($new | Select-Object -First 25)){
    $why=''; foreach($d in $dis){ if($d.Root -and $e.Exe -and ([string]$e.Exe).ToLower().StartsWith(([string]$d.Root).ToLower()+'\')){ $why=" (created again by '$($d.Group)')"; break } }
    [void]$L.Add("   - $(Mech-Label $e): $(Disp-Name $e) [$($e.Loc)], $($e.Class)$why")
  }
  [void]$L.Add(''); [void]$L.Add('3) APPLICATIONS RUNNING DESPITE BEING DISABLED')
  $procs=@(Get-CimInstance Win32_Process); $byPid=@{}; foreach($p in $procs){ $byPid[[int]$p.ProcessId]=$p }
  $svcs=@(Get-CimInstance Win32_Service); $svcByPid=@{}; foreach($s in $svcs){ if([int]$s.ProcessId -gt 0){ $svcByPid[[int]$s.ProcessId]=$s } }
  $schedPid=0; $sc=@($svcs | Where-Object { $_.Name -eq 'Schedule' })[0]; if($sc){ $schedPid=[int]$sc.ProcessId }
  $groups=@{}; foreach($d in $dis){ $k=[string]$d.GroupKey; if(-not $groups.ContainsKey($k)){ $groups[$k]=@{Name=[string]$d.Group;Root=[string]$d.Root;Exes=@()} }; if($d.Exe){ $groups[$k].Exes+=([string]$d.Exe).ToLower() } }
  $found=0
  foreach($k in $groups.Keys){
    $g=$groups[$k]; $hits=@()
    foreach($p in $procs){
      $pa=([string]$p.ExecutablePath).ToLower(); if(-not $pa -or $pa.StartsWith($env:SystemRoot.ToLower())){ continue }
      if(($g.Root -and $g.Root -notlike 'pkg:*' -and $pa.StartsWith(([string]$g.Root).ToLower()+'\')) -or ($g.Exes -contains $pa)){ $hits+=$p }
    }
    if($hits.Count){
      $found++; [void]$L.Add(''); [void]$L.Add("   '$($g.Name)' is running ($($hits.Count) process(es)) although it was disabled:")
      foreach($p in ($hits | Select-Object -First 4)){
        $tr=Trace-Proc $p $byPid $svcByPid $es $schedPid; $age=''
        try{ $cd=[DateTime]$p.CreationDate; $age=" started "+[Math]::Round(($cd-$bootNow).TotalMinutes,1)+" min after boot" }catch{}
        [void]$L.Add("     * $($p.Name) (PID $($p.ProcessId))$age. Confidence: $($tr.Conf)")
        foreach($x in $tr.Ev){ [void]$L.Add("         $x") }
      }
    }
  }
  if($found -eq 0){ [void]$L.Add('   None of the disabled applications are running right now.') }
  [void]$L.Add(''); [void]$L.Add('Confidence: Confirmed = a Windows service owns the process. Probable = an enabled startup entry points at the same file. Unknown = it could have been started by another program or by you. Task Scheduler history is not enabled by default in Windows, so a scheduled task can only be named as probable.')
  Say "Verification finished: $($re.Count) re-enabled, $found application(s) running despite being disabled."
  Show-Out 'Startup verification' (($L -join "`n"))
}
function Su-Verify{
  if(-not (Test-Path -LiteralPath $SuBaseFile)){ [void][Windows.MessageBox]::Show('There is no baseline yet. Disable at least one startup entry first (a baseline is saved automatically), then restart Windows and run Verify.','Obsidian Optimizer','OK','Information'); return }
  $base=Get-Content -LiteralPath $SuBaseFile -Raw | ConvertFrom-Json
  Say 'Verifying startup configuration...'
  Su-ScanAsync ({ param($scan) Su-VerifyReport $scan $base }.GetNewClosure())
}
# ---------------- scanning (runs in the background so the window stays smooth)
function Su-ScanAsync($cb){
  if($StartBusy){ Say 'A startup scan is already running.'; return }
  $script:StartBusy=$true
  $rs=[runspacefactory]::CreateRunspace(); $rs.Open(); $recs=@(Su-Records)
  $rs.SessionStateProxy.SetVariable('RecSvc',@($recs | Where-Object { $_.Mech -eq 'Service' } | ForEach-Object { $_.X.Svc }))
  $rs.SessionStateProxy.SetVariable('RecTasks',@($recs | Where-Object { $_.Mech -eq 'Task' } | ForEach-Object { $_.X.Path }))
  $rs.SessionStateProxy.SetVariable('AllSvc',[bool]$StartAllSvcTg.IsChecked)
  $ps=[powershell]::Create(); $ps.Runspace=$rs; [void]$ps.AddScript($StartScanCode); $h=$ps.BeginInvoke()
  $tm=New-Object System.Windows.Threading.DispatcherTimer; $tm.Interval=[TimeSpan]::FromMilliseconds(250)
  $tm.Add_Tick({
    if($h.IsCompleted){
      $tm.Stop(); $res=$null
      try{ $o=@($ps.EndInvoke($h)); if($o.Count){ $res=$o[$o.Count-1] } }catch{ Wlog "Startup scan: $($_.Exception.Message)" }
      try{ $ps.Dispose(); $rs.Dispose() }catch{}
      $global:StartBusy=$false
      try{ & $cb $res }catch{ Wlog "Startup callback: $($_.Exception.Message)"; Say "Startup page error: $($_.Exception.Message)" }
    }
  }.GetNewClosure())
  $tm.Start()
}
function Su-Load($force){
  if($SuData -and -not $force){ Su-Render; Su-CheckBanner; return }
  $StartInfo.Text='Scanning startup entries, services and tasks... this takes a few seconds.'; $StartList.Children.Clear()
  Su-ScanAsync { param($scan) Su-ScanDone $scan }
}
function Su-ScanDone($scan){
  if(-not $scan){ $StartInfo.Text='The scan did not finish. Press Rescan to try again.'; return }
  $es=@($scan.Entries)
  foreach($e in $es){ $r=Classify-Entry $e; $e | Add-Member -NotePropertyName Class -NotePropertyValue ([string]$r[0]) -Force; $e | Add-Member -NotePropertyName Why -NotePropertyValue ([string]$r[1]) -Force; $e | Add-Member -NotePropertyName Manage -NotePropertyValue ([bool]($r[0] -ne 'Protected' -and $e.Mech -ne 'System')) -Force }
  $gs=@(Build-Groups $es); foreach($g in $gs){ Group-Calc $g $scan.Procs }
  $singles=@(); foreach($e in $es){ $sg=[pscustomobject]@{Key='e:'+$e.Id;Members=@($e);Name=(Disp-Name $e);Pub=[string]$e.Pub;Class='Optional';On=$false;Lock=$false;Rank=2;Live='';Hint=''}; Group-Calc $sg $scan.Procs; $singles+=$sg }
  $eg=@{}; foreach($g in $gs){ foreach($m in $g.Members){ $ex=([string]$m.Exe).ToLower(); if($ex){ if(-not $eg.ContainsKey($ex)){ $eg[$ex]=New-Object System.Collections.ArrayList }; if(-not $eg[$ex].Contains($g.Key)){ [void]$eg[$ex].Add($g.Key) } } } }
  $script:SuExeGroups=$eg
  $script:SuData=@{Entries=$es;Groups=$gs;Singles=$singles;Procs=$scan.Procs;Time=(Get-Date)}
  Su-CheckBanner; Su-Render
}
# ---------------- interface
function Su-Badge($bd,$bt,$cls){ $bd.BorderBrush=(Brush $ClsBd[$cls]); $bt.Foreground=(Brush $ClsFg[$cls]); $bt.Text=$ClsShort[$cls] }
function Su-Match($g,$q,$f){
  foreach($m in $g.Members){
    $ok=$true
    if($q){ $txt=(("$($g.Name) $(Disp-Name $m) $($m.Pub) $($m.Exe) $($m.Loc) $($m.Cmd)").ToLower()); if(-not $txt.Contains($q)){ $ok=$false } }
    if($ok){
      switch($f){
        'Enabled'{ if(-not $m.Enabled){ $ok=$false } }
        'Disabled'{ if($m.Enabled){ $ok=$false } }
        'Safe to disable'{ if($m.Class -ne 'Safe'){ $ok=$false } }
        'Optional, your choice'{ if($m.Class -ne 'Optional'){ $ok=$false } }
        'Advanced, risky'{ if($m.Class -ne 'Advanced'){ $ok=$false } }
        'Essential Windows part'{ if($m.Class -ne 'Protected'){ $ok=$false } }
        'Disabled by this tool'{ if(@($script:SuRecIds | Where-Object { $_ -eq $m.Id }).Count -eq 0){ $ok=$false } }
        'Running now'{ if($g.Live -like 'not running*'){ $ok=$false } }
      }
    }
    if($ok){ return $true }
  }
  $false
}
function Su-Render{
  if(-not $SuData){ return }
  $q=$StartSearch.Text.Trim().ToLower(); $f=[string]$StartFilter.SelectedItem; if(-not $f){ $f='All' }
  $showWin=[bool]$StartWinTg.IsChecked -or $f -eq 'Essential Windows part'
  $script:SuRecIds=@(Su-Records | ForEach-Object { $_.EntryId })
  if([bool]$StartGroupTg.IsChecked){ $src=$SuData.Groups }else{ $src=$SuData.Singles }
  $vis=@($src | Where-Object { ($showWin -or $_.Rank -lt 4) -and (Su-Match $_ $q $f) })
  $vis=@($vis | Sort-Object @{Expression={ if($_.On){0}else{1} }},@{Expression={ $_.Rank }},@{Expression={ $_.Name }})
  $ent=@($SuData.Entries); $en=@($ent | Where-Object { $_.Enabled }).Count
  $safeOn=@($SuData.Groups | Where-Object { $_.On -and $_.Rank -le 2 -and $_.Live -notlike 'not running*' }).Count
  $StartInfo.Text="$($vis.Count) shown of $(@($src).Count). $($ent.Count) startup entries found, $en enabled. $safeOn safe or optional apps are running now. Startup impact is not exposed by Windows, so RAM and CPU are measured from processes that run right now."
  $StartList.Children.Clear(); $script:SuCards=@{}
  if(-not $script:SuT){ $script:SuT=New-Object System.Windows.Threading.DispatcherTimer; $SuT.Interval=[TimeSpan]::FromMilliseconds(16); $SuT.Add_Tick({ Su-Fill 6 }) }
  $SuT.Stop(); $script:SuQ=New-Object System.Collections.Queue; $script:SuFillN=0
  foreach($g in $vis){ $SuQ.Enqueue($g) }
  Su-Fill 12; if($SuQ.Count -gt 0){ $SuT.Start() }
}
function Su-Fill($n){
  for($k=0;$k -lt $n -and $SuQ.Count -gt 0;$k++){ $g=$SuQ.Dequeue(); $c=Su-Card $g; [void]$StartList.Children.Add($c); if($SuFillN -lt 12){ Animate-In $c $SuFillN }else{ $c.Opacity=1; $c.RenderTransform.Y=0 }; $script:SuFillN++ }
  if($SuQ.Count -eq 0){ $SuT.Stop() }
}
function Su-Desc($g){
  $mech=@($g.Members | ForEach-Object { Mech-Label $_ } | Select-Object -Unique); $pub=$g.Pub; if(-not $pub){ $pub='publisher unknown' }
  $s="$pub  |  $($g.Members.Count) component(s): "+($mech -join ', ')+"  |  $($g.Live)"
  if(@($script:SuRecIds | Where-Object { $id=$_; @($g.Members | Where-Object { $_.Id -eq $id }).Count }).Count){ $s+='  |  changed by this tool' }
  $s
}
function Su-Card($g){
  $c=[Windows.Markup.XamlReader]::Parse($SCardX)
  $c.FindName('I').Text=(Gly 'Startup'); $c.FindName('N').Text=$g.Name; $d=$c.FindName('D'); $d.Text=(Su-Desc $g); $d.ToolTip=$d.Text
  Su-Badge $c.FindName('Bd') $c.FindName('Bt') $g.Class
  $sub=$c.FindName('Sub'); $dt=$c.FindName('Dt'); $dt.Style=$Win.FindResource('Btn'); $dt.Tag=@{G=$g;Sub=$sub}; $dt.Add_Click($SuDetails)
  $tb=New-Object Windows.Controls.Primitives.ToggleButton; $tb.Style=$Win.FindResource('Sw'); $tb.IsChecked=$g.On; $tb.Tag=@{G=$g;D=$d}
  if($g.Lock){ $tb.IsEnabled=$false; $tb.ToolTip='Essential Windows parts are protected and cannot be changed here.' }else{ $tb.Add_Click($SuGroupClick) }
  $c.FindName('Slot').Content=$tb
  $script:SuCards[$g.Key]=@{Toggle=$tb;D=$d;Sub=$sub;Dt=$dt;Bd=$c.FindName('Bd');Bt=$c.FindName('Bt')}
  $c
}
function Su-Row($m,$g){
  $r=[Windows.Markup.XamlReader]::Parse($SRowX)
  $r.FindName('RN').Text=("$(Disp-Name $m)   ($(Mech-Label $m))")
  $st='Disabled'; if($m.Enabled){ $st='Enabled' }; $pub=$m.Pub; if(-not $pub){ $pub='unknown publisher' }
  $imp='not running now'
  if($m.Exe){ $k=([string]$m.Exe).ToLower(); if($SuData.Procs.ContainsKey($k)){ $p=$SuData.Procs[$k]; $imp=('running: {0} process(es), {1:N0} MB RAM, {2:N0} s CPU' -f $p.N,($p.M/1MB),$p.C) } }
  $r.FindName('R1').Text="Status: $st  |  Where: $($m.Loc)  |  Publisher: $pub  |  $imp"
  $path=[string]$m.Exe; if(-not $path){ $path=[string]$m.Cmd }; if(-not $path){ $path='path could not be resolved' }
  $line2="Path: $path  |  Why this class: $($m.Why)"; if($m.Rel){ $line2+="  |  Related because: $($m.Rel)" }
  $rec=@(Su-Records | Where-Object { $_.EntryId -eq $m.Id })[0]; if($rec){ $line2+="  |  Disabled by this tool on $($rec.When)" }
  $r.FindName('R2').Text=$line2; $r.ToolTip=$line2
  Su-Badge $r.FindName('RBd') $r.FindName('RBt') $m.Class
  if($m.Manage){ $tb=New-Object Windows.Controls.Primitives.ToggleButton; $tb.Style=$Win.FindResource('Sw'); $tb.IsChecked=$m.Enabled; $tb.Tag=@{E=$m;G=$g}; $tb.Add_Click($SuEntryClick); $r.FindName('RSlot').Content=$tb }
  else{ $t=New-Object Windows.Controls.TextBlock; $t.Text='locked'; $t.Foreground=(Brush '#666666'); $t.FontSize=11; $r.FindName('RSlot').Content=$t }
  $r
}
function Su-FillSub($g,$sub){ $sub.Children.Clear(); foreach($m in $g.Members){ [void]$sub.Children.Add((Su-Row $m $g)) }; if($g.Hint){ $h=New-Object Windows.Controls.TextBlock; $h.Text=$g.Hint; $h.Foreground=(Brush '#9a9a9a'); $h.FontSize=11; $h.Margin='2,2,0,4'; $h.TextWrapping='Wrap'; [void]$sub.Children.Add($h) } }
function Su-RefreshCard($g){
  $c=$SuCards[$g.Key]; if(-not $c){ return }
  $c.Toggle.IsChecked=$g.On; $c.D.Text=(Su-Desc $g); Su-Badge $c.Bd $c.Bt $g.Class
  if($c.Sub.Visibility -eq 'Visible'){ Su-FillSub $g $c.Sub }
}
$SuDetails={ $t=$this.Tag; if($t.Sub.Visibility -eq 'Visible'){ $t.Sub.Visibility='Collapsed'; $this.Content='Details' }else{ Su-FillSub $t.G $t.Sub; $t.Sub.Visibility='Visible'; $this.Content='Hide' } }
$SuGroupClick={
  $t=$this.Tag; $g=$t.G; $on=[bool]$this.IsChecked
  if($on){ [void](Su-GroupEnable $g) }else{ $r=Su-GroupDisable $g; if(-not $r){ } }
  Su-RefreshCard $g
}
$SuEntryClick={
  $t=$this.Tag; $on=[bool]$this.IsChecked; $r=Su-EntryToggle $t.E $t.G $on
  if(-not $r){ $this.IsChecked=(-not $on) }
  Su-RefreshCard $t.G
}
function Su-Help{
  Show-Out 'What the startup manager scans' @"
SCANNED
- Registry Run and RunOnce entries (current user, all users, 32-bit)
- Policy Run entries (HKCU and HKLM Policies\Explorer\Run)
- Startup folder shortcuts (current user and all users)
- Windows services that start automatically (plus manual ones that are running). Turn on All services to list every service, including manual and disabled ones
- Scheduled tasks that run at startup or at sign-in, plus timed or event tasks of third-party programs (updaters that relaunch an app)
- Store (packaged) app startup tasks
- Read-only: Winlogon Shell and Userinit, BootExecute, AppInit_DLLs, debugger hooks

NOT scanned (Windows or the app may start things through these, so they are not guessed)
- Kernel drivers and boot-start drivers
- Active Setup components, shell extensions, browser helper objects, print monitors
- Programs started by other programs, or by Group Policy scripts

HOW CHANGES ARE MADE
- Run entries and startup folder items: the same 'disabled' flag that Task Manager uses (nothing is deleted)
- RunOnce and policy entries: the value is removed after its data is saved
- Services: start type set to Disabled, original start type saved
- Scheduled tasks: task disabled, original state saved
- Store apps: startup task set to disabled
Every change is read back to confirm it. Everything can be restored.

CLASSES
- Safe to disable: updaters, telemetry and rarely used Windows features
- Optional: popular apps where it is your choice
- Advanced: hardware helpers, security software, VPN, unknown third-party services (never changed automatically)
- Essential Windows part: protected, cannot be changed here
"@
}

# ---------------- wiring
$BMakeActive.Add_Click({ Cpu-MakeActive })
$BCpuApply.Add_Click({ Cpu-Apply })
$LnkRestore.Add_MouseLeftButtonUp({ Cpu-Restore })
$PlanBox.Add_SelectionChanged({ if(-not $CpuBusy){ Cpu-Load } })
$BDup.Add_Click({ Cpu-Duplicate })
$BDel.Add_Click({ Cpu-Delete })
$QfPerf.Add_Click({ Cpu-Preset 'Performance' })
$QfBal.Add_Click({ Cpu-Preset 'Balanced' })
$QfEff.Add_Click({ Cpu-Preset 'Efficiency' })
$QfGame.Add_Click({ Cpu-Preset 'Gaming' })
$QfExt.Add_Click({ Cpu-Preset 'Extreme' })
$QfIns.Add_Click({ Cpu-Preset 'Insane' })
$QfBat.Add_Click({ Cpu-Preset 'Battery' })
$BExtPlan.Add_Click({ Cpu-NewPlan 'Extreme' })
$BInsPlan.Add_Click({ if([Windows.MessageBox]::Show('The Insane plan stops the CPU from ever entering idle states and pins it to performance cores. The CPU runs hotter and uses much more power, also when idle. Create it?','Obsidian Optimizer','YesNo','Warning') -eq 'Yes'){ Cpu-NewPlan 'Insane' } })
$ReapplyTg.Add_Click({ if($ReapplyTg.IsChecked){ Remove-Item $NoReapplyFlag -Force -ErrorAction SilentlyContinue; Say 'Saved tweaks will be re-applied when the app opens.' }else{ Set-Content $NoReapplyFlag 'off'; Say 'Saved tweaks will not be re-applied at launch.' } })
$BgTg.Add_Click({ Set-Bg ([bool]$BgTg.IsChecked) })
foreach($n in 'All','Enabled','Disabled','Safe to disable','Optional, your choice','Advanced, risky','Essential Windows part','Disabled by this tool','Running now'){ [void]$StartFilter.Items.Add($n) }
$StartFilter.SelectedIndex=0
$StartSearch.Add_TextChanged({ if($StartSearch.Text){ $StartPh.Visibility='Collapsed' }else{ $StartPh.Visibility='Visible' }; if($SuData){ Su-Render } })
$StartFilter.Add_SelectionChanged({ if($SuData){ Su-Render } })
$StartGroupTg.Add_Click({ if($SuData){ Su-Render } })
$StartWinTg.Add_Click({ if($SuData){ Su-Render } })
$StartAllSvcTg.Add_Click({ Su-Load $true })
$BStartScan.Add_Click({ Su-Load $true })
$BStartVerify.Add_Click({ Su-Verify })
$BStartBanner.Add_Click({ Su-Verify })
$BStartRestore.Add_Click({ Su-RestoreAll })
$BStartHelp.Add_Click({ Su-Help })
$BMgrAdd.Add_Click({ Boost-AddCustom })
$BBoostAll.Add_Click({ Boost-All })
$BRestoreAll.Add_Click({ Restore-All })
$BMgrRefresh.Add_Click({ if($MgrKind){ Mgr-Load $MgrKind } })
$BRPToggle.Add_Click({
  $script:AutoRP = -not $AutoRP
  try{ if($AutoRP){ Remove-Item "$AppDir\norp.flag" -Force -ErrorAction SilentlyContinue; Say 'Apply will create a restore point first.' }else{ Set-Content "$AppDir\norp.flag" 'off'; Say 'Apply will NOT create a restore point.' } }catch{}
  Update-RPBtn
})
$BApply.Add_Click({ Do-ApplyAll })
$BClean.Add_Click({ Do-Clean })
$BScan.Add_Click({ Smart-Scan })
$BRestore.Add_Click({ try{ $script:RPDone=$false; Say 'Creating restore point...'; Flush; Make-RP; Say 'Restore point request finished (see log if skipped).' }catch{ Say "Error: $($_.Exception.Message)" } })
$PRec.Add_Click({ Apply-Preset @('Privacy','Permissions','System','Memory','Tasks') })
$PGame.Add_Click({ Apply-Preset @('Gaming','Graphics','NVIDIA','AMD','Input','System','Memory','Power','Network') })
$POld.Add_Click({ Apply-PresetNames @('OldPC') @('Best-performance visual effects','Disable transparency','Disable minimize animation','Disable taskbar animations','Disable list fade','Disable list shadows','Disable Aero Peek','Disable background apps','Background apps policy','Faster menu response','Faster hover time','Faster service shutdown','Auto-end hung tasks','Shorter hung app timeout','Shorter app kill timeout','Remove startup delay','Disable telemetry','Disable Connected User Experiences and Telemetry','Disable Windows Error Reporting','Disable advertising ID','Disable tips and tricks','Disable Start suggestions','Disable Cortana','Disable web search','Disable Delivery Optimization','Disable Widgets','Disable Windows Search indexing') })
$PPriv.Add_Click({ Apply-Preset @('Privacy','Permissions','Tasks') })
$QBrowse.Add_Click({ Show-Page 'All' })
$QTurbo.Add_Click({ Show-Page 'Turbo' })
$QBoost.Add_Click({ Show-Page 'Booster' })
$QEss.Add_Click({ Show-Page 'Essentials' })
$QWifi.Add_Click({ if([Windows.MessageBox]::Show('Boost your Wi-Fi now? Adapter power saving and wake features are switched off, roaming and band are tuned, Wi-Fi power mode goes to maximum, the fastest DNS is set and the connection restarts for a few seconds. You can undo everything on the Wi-Fi Booster page.','Obsidian Optimizer','YesNo','Question') -eq 'Yes'){ Run-Async 'Wi-Fi Boost' 'Wifi-Boost' } })
$QOpts.Add_Click({ if($HomeOpts.Visibility -eq 'Visible'){ $HomeOpts.Visibility='Collapsed' }else{ $HomeOpts.Visibility='Visible' } })
$QGame.Add_Click({ Apply-Preset @('Gaming','Graphics','NVIDIA','AMD','Input','System','Memory','Power','Network') })
$QLog.Add_Click({ Start-Process explorer.exe $AppDir })
$BClear.Add_Click({ foreach($t in $Vis){ if($t.Type -ne 'A'){ $t.Want=$false } }; if($Cat -ne 'Home'){ Show-Page $Cat }; Update-Pending })
$BMin.Add_Click({ $Win.WindowState='Minimized' })
$BClose.Add_Click({ $Win.Close() })
$TB.Add_MouseLeftButtonDown({ try{ $Win.DragMove() }catch{} })
$Search.Add_TextChanged({ if($Search.Text){$Ph.Visibility='Collapsed'}else{$Ph.Visibility='Visible'}; if($Init){ Show-Page $Cat } })
# --- version label + background update check against GitHub Releases (silent on any failure)
$Win.FindName('VerT').Text="v$AppVersion"
$script:UpdUrl="https://github.com/$UpdRepo/releases/latest"
$Win.FindName('BUpd').Add_Click({ Start-Process $script:UpdUrl })
function Start-UpdateCheck{
  $script:UpdPS=[PowerShell]::Create().AddScript({ param($r)
    [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12
    Invoke-RestMethod -Uri "https://api.github.com/repos/$r/releases/latest" -Headers @{'User-Agent'='ObsidianOptimizer'} -TimeoutSec 8 }).AddArgument($UpdRepo)
  $script:UpdAR=$UpdPS.BeginInvoke()
  $script:UpdTm=New-Object System.Windows.Threading.DispatcherTimer; $UpdTm.Interval=[TimeSpan]::FromSeconds(1)
  $UpdTm.Add_Tick({
    if(-not $script:UpdAR.IsCompleted){ return }; $script:UpdTm.Stop()
    try{
      $rel=@($script:UpdPS.EndInvoke($script:UpdAR))[0]; $tag=[string]$rel.tag_name
      $nv=[version](($tag -replace '^[vV]','') -replace '[^0-9.].*$','')
      if($nv -gt [version]$AppVersion){
        if($rel.html_url){ $script:UpdUrl=[string]$rel.html_url }
        $Win.FindName('UpdT').Text="Update available: $tag"; $Win.FindName('BUpd').Visibility='Visible'
        Say "A new version ($tag) is available. Click 'Update available' at the top to download it."; Wlog "UPDATE available $tag"
      }
    }catch{ Wlog "UPDATE check skipped: $($_.Exception.Message)" }
    finally{ try{ $script:UpdPS.Dispose() }catch{} }
  })
  $UpdTm.Start()
}
$Win.Add_ContentRendered({
  if($script:Init){return}; $script:Init=$true
  try{
    Say 'Scanning system state...'; $SplashSync.Msg='Scanning tweaks and system state...'; Flush
    $os=Get-CimInstance Win32_OperatingSystem; $script:BootTime=$os.LastBootUpTime
    $Sys.Text="$($os.Caption)`nBuild $($os.BuildNumber)`n$([Math]::Round($os.TotalVisibleMemorySize/1MB)) GB RAM"
    $ChipOS.Text=($os.Caption -replace 'Microsoft ','')
    [void][Ob]::Cpu()
    $script:S_Cpu=New-Stat 'CPU' 0xE945 $true; $script:S_Ram=New-Stat 'Memory' 0xE7F4 $true; $script:S_Proc=New-Stat 'Processes' 0xE71D $false; $script:S_Up=New-Stat 'Uptime' 0xE81C $false; $script:S_Net=New-Stat 'Network' 0xE774 $false; $script:S_Gpu=New-Stat 'GPU' 0xE7F4 $true
    Update-RPBtn; Load-State
    $ReapplyTg.IsChecked=-not (Test-Path $NoReapplyFlag); $BgTg.IsChecked=[bool](Get-ScheduledTask -TaskName $TaskName -ErrorAction SilentlyContinue)
    if($BgTg.IsChecked){ try{ Update-Core }catch{} }
    $script:ReapplyMsg=''
    if(-not (Test-Path $ProfFile)){ Save-Profile @($Vis | Where-Object { $_.Type -ne 'A' -and $_.Cur } | ForEach-Object { $_.Id }) }
    elseif($ReapplyTg.IsChecked){ $SplashSync.Msg='Re-applying your saved tweaks...'; $nre=Enforce-Profile; try{ [void](Boost-Reapply) }catch{}; if($nre -gt 0){ $script:ReapplyMsg="Re-applied $nre saved tweaks that had been reset since last time." } }
    Build-Nav
    $nT=@($Vis | Where-Object { $_.Type -ne 'A' }).Count; $nA=@($Vis | Where-Object { $_.Type -eq 'A' }).Count; $ChipTw.Text="$nT toggles + $nA actions"
    Make-Stars; Make-Rings; Show-Page 'Home'; Update-Pending; Tick-Stats
    $script:T1=New-Object System.Windows.Threading.DispatcherTimer; $T1.Interval=[TimeSpan]::FromMilliseconds(1200); $T1.Add_Tick({ Tick-Stats }); $T1.Start()
    $script:FillT=New-Object System.Windows.Threading.DispatcherTimer; $FillT.Interval=[TimeSpan]::FromMilliseconds(16); $FillT.Add_Tick({ Fill-Step 6 })
    $script:WarmI=0; $script:WarmT=New-Object System.Windows.Threading.DispatcherTimer; $WarmT.Interval=[TimeSpan]::FromMilliseconds(40); $WarmT.Add_Tick({ Warm-Step }); $WarmT.Start()
    Start-LiveWorker
    try{ Invoke-Expression ($TurboPre -replace '(?m)^function ','function global:'); Turbo-Recover; Turbo-ResumeStale }catch{}
    $script:TurboT=New-Object System.Windows.Threading.DispatcherTimer; $TurboT.Interval=[TimeSpan]::FromSeconds(4); $TurboT.Add_Tick({ Turbo-Tick }); if(Test-Path "$AppDir\turbo-auto.flag"){ $TurboT.Start() }
    $script:T2=New-Object System.Windows.Threading.DispatcherTimer; $T2.Interval=[TimeSpan]::FromMilliseconds(4500); $T2.Add_Tick({ Shoot })
    try{ Start-FeatureScan }catch{}
    if($ReapplyMsg){ Say $ReapplyMsg }else{ Say "Ready. Pick your tweaks, then press Apply." }
    $SplashSync.Msg='Ready'; $SplashSync.Close=$true; $Stage.BeginAnimation([System.Windows.UIElement]::OpacityProperty,(Anim 0 1 450)); Show-Page 'Home'
    Ensure-Shortcut
    try{ Start-UpdateCheck }catch{}
  }catch{ $SplashSync.Close=$true; $Stage.BeginAnimation([System.Windows.UIElement]::OpacityProperty,(Anim 0 1 300)); Say "Startup error: $($_.Exception.Message)"; Wlog "STARTUP $($_.Exception.Message)" }
})
[void]$Win.ShowDialog()
$LiveCache.Run=$false; try{ $LivePS.Stop() }catch{}
}catch{
  try{ $SplashSync.Close=$true; Start-Sleep -Milliseconds 400 }catch{}
  try{ Add-Type -AssemblyName PresentationFramework; [Windows.MessageBox]::Show(($_ | Out-String),'Obsidian Optimizer - error') | Out-Null }catch{}
}