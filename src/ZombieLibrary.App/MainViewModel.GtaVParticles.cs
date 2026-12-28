using System.IO;
using System.Windows;
using ZombieLibrary.App.Browsing;
using ZombieLibrary.App.Viewers;
using ZombieLibrary.Core.Formats.Gtav;

namespace ZombieLibrary.App;

public sealed partial class MainViewModel
{
    bool TryOpenGtaVParticleEffects(BrowserNode node)
    {
        if (!node.Name.EndsWith(".ypt", StringComparison.OrdinalIgnoreCase))
            return false;

        var bytes = ReadBytes(node) ?? throw new InvalidDataException("Could not read the particle effects resource.");
        var file = ParticleEffectsFile.Load(bytes);
        Window viewer = file.Drawables.Count == 0 && file.Textures is { Textures.Count: > 0 } textures
            ? new TextureViewerWindow(node.Name, textures, null, settings, readOnlyGame: "GTA V particle effects")
            : new ModelViewerWindow(node.Name, file, settings);
        viewer.Owner = Application.Current.MainWindow;
        viewer.Show();
        return true;
    }
}
