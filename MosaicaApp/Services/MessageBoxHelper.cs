using Avalonia.Controls;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MosaicaApp.Services
{
    public static class MessageBoxHelper
    {
        public static async Task Show(string message, Window? owner = null)
        {
            var dlg = new Window
            {
                Width = 300,
                Height = 150,
                Title = "Сообщение",
                Content = new TextBlock
                {
                    Text = message,
                    VerticalAlignment = Avalonia.Layout.VerticalAlignment.Center,
                    HorizontalAlignment = Avalonia.Layout.HorizontalAlignment.Center,
                    TextWrapping = Avalonia.Media.TextWrapping.Wrap
                }
            };
            await dlg.ShowDialog(owner);
        }
    }
}
