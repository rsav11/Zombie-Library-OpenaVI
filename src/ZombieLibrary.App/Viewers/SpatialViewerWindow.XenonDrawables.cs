using System.IO;
using ZombieLibrary.App.Services;
using ZombieLibrary.Core.Formats.Gtav;

namespace ZombieLibrary.App.Viewers;

public partial class SpatialViewerWindow
{
    internal static SpatialViewerWindow CreateXenonDrawableCollision(string fileName, XenonDrawableBounds bounds, AppSettings settings)
    {
        bool dictionary = Path.GetExtension(fileName).ToLowerInvariant() is ".xdd" or ".ydd";
        var viewer = dictionary
            ? new SpatialViewerWindow(fileName, bounds.Entries, settings, _ => null)
            : new SpatialViewerWindow(fileName, bounds.Entries[0].Bound, settings);
        viewer.Title = $"{fileName} - Xbox 360 Collision Viewer";
        return viewer;
    }
}
