using Avalonia.Controls;
using Avalonia.Interactivity;
using MosaicaApp.Services;

namespace MosaicaApp
{
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();
            ContentArea.Content = new ProductPage();
        }

        private void OpenProductPage(object? sender, RoutedEventArgs e)
        {
            ContentArea.Content = new ProductPage();
        }

    }
}