using System.IO;
using System.Windows;
using ZombieLibrary.App.Browsing;
using ZombieLibrary.App.Services;
using ZombieLibrary.App.Viewers;
using ZombieLibrary.Core.Formats.Gtav;

namespace ZombieLibrary.App;

public sealed partial class MainViewModel
{
    bool TryOpenMaxPayneNavmesh(BrowserNode node)
    {
        if (LegacySessionFor(node)?.Kind != GameKind.MaxPayne3 ||
            !node.Name.EndsWith(".wnv", StringComparison.OrdinalIgnoreCase))
            return false;

        try
        {
            byte[] bytes = ReadBytes(node) ?? throw new InvalidDataException("The navigation mesh resource is unavailable.");
            var viewer = new SpatialViewerWindow(node.Name, Navmesh.LoadMaxPayne(bytes), settings)
            {
                Owner = Application.Current.MainWindow,
                Title = $"{node.Name} - Max Payne 3 Navmesh Viewer",
            };
            viewer.Show();
        }
        catch (Exception error) when (error is IOException or InvalidDataException or UnauthorizedAccessException or
            InvalidOperationException or OverflowException)
        {
            ReportOpenFailure(node.Name, error);
        }
        return true;
    }
}
