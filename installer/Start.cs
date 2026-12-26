using System;
using System.Diagnostics;
using System.IO;
using System.Windows.Forms;

class Launcher
{
    [STAThread]
    static void Main()
    {
        string folder = AppDomain.CurrentDomain.BaseDirectory;
        string java = Path.Combine(folder, "jdk-21.0.13.1+2-jre");
        var launch = new ProcessStartInfo(Path.Combine(folder, "PCraft-native.exe"))
        {
            WorkingDirectory = folder,
            UseShellExecute = false
        };
        launch.EnvironmentVariables["JAVA_HOME"] = java;
        launch.EnvironmentVariables["PATH"] = Path.Combine(java, "bin") + ";" + Environment.GetEnvironmentVariable("PATH");
        try
        {
            Process.Start(launch);
        }
        catch (Exception error)
        {
            MessageBox.Show(error.Message, "PCraft", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
    }
}