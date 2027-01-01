using CommunityToolkit.Maui.Core.Platform;
using Worldolio.Data.Logging;
using WorldolioMauiPOC.Utility;
using WorldolioMauiPOC.ViewModels.Settings;

namespace WorldolioMauiPOC.Views;

public partial class Settings : ContentPage
{
    private ILogger _logger;
    private SettingsViewModel _viewModel;
    
	public Settings(
        SettingsViewModel viewModel,
        IToolbarHelper toolbarHelper,
        ILogger logger)
	{
        logger.Debug(() => $"Settings init");
        BindingContext = viewModel;

        InitializeComponent();

        this.ToolbarItems.Add(toolbarHelper.CreateDoneButton());

        _logger = logger;
        _viewModel = viewModel;
    }

    protected override void OnDisappearing()
    {
        _logger.Debug(() => $"Settings OnDisappearing");
        base.OnDisappearing();
        // on android the keyboard does not go away when the screen is closed
        SettingIdsEntry.HideKeyboardAsync(CancellationToken.None);
    }

    private void DropGestureRecognizer_DragOver(object sender, DragEventArgs e)
    {
#if WINDOWS
//        _logger.Debug(() => $"Settings DropGestureRecognizer_DragOver == {sender.GetType().FullName} ");
        // DataPackageOperation.Move does not exist until .NET 11
        e.AcceptedOperation = DataPackageOperation.Copy;
        if (e.PlatformArgs?.DragEventArgs is Microsoft.UI.Xaml.DragEventArgs winArgs)
        {
            // do not let the default fire or it will pevent the drop
            // this will still allow the RelayCommand to fire
            winArgs.Handled = true;
        }
        var dragUI = e.PlatformArgs?.DragEventArgs?.DragUIOverride;
        if (dragUI != null)
        {
            // Hide the "Copy" icon completely
            dragUI.IsGlyphVisible = false;

            dragUI.Caption = "Move here";
            dragUI.IsCaptionVisible = true;
        }
#endif
    }

    private void DropGestureRecognizer_DragOver_Default(object sender, DragEventArgs e)
    {
#if WINDOWS
        //_logger.Debug(() => $"Settings DropGestureRecognizer_DragOver_Default == {sender.GetType().FullName} ");
        // by default show that dropping is not allowed, each individual target will show it is allowed in DropGestureRecognizer_DragOver
        e.AcceptedOperation = DataPackageOperation.None;
#endif
    }
}