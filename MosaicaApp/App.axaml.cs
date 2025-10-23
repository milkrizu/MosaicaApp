using Avalonia;
using Avalonia.Controls.ApplicationLifetimes;
using Avalonia.Markup.Xaml;
using MosaicaApp.Data;
using System;
using System.Linq;
using Microsoft.EntityFrameworkCore;


namespace MosaicaApp
{
    public partial class App : Application
    {
        public static AppDbContext dbContext { get; private set; } = null!;

        public override void Initialize()
        {
            AvaloniaXamlLoader.Load(this);
        }

        public override void OnFrameworkInitializationCompleted()
        {
            dbContext = new AppDbContext();

            try
            {
                dbContext.Database.EnsureCreated();
                Console.WriteLine("База успешно соединена");
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Ошибка в соединение базы: {ex.Message}");
            }

            if (ApplicationLifetime is IClassicDesktopStyleApplicationLifetime desktop)
            {
                desktop.MainWindow = new MainWindow();
            }

            base.OnFrameworkInitializationCompleted();
        }

        public static decimal GetProductCost(int productId)
        {
            var q = from pm in dbContext.ProductMaterials
                    where pm.ProductId == productId
                    join m in dbContext.Materials on pm.MaterialId equals m.Id
                    join mt in dbContext.MaterialTypes on m.TypeId equals mt.Id
                    select (decimal)pm.MaterialQty * (decimal)m.Price * (1 + (decimal)(mt.LosePercentage ?? 0m));

            return Math.Round(q.Any() ? q.Sum() : 0m, 2);
        }
    }
}