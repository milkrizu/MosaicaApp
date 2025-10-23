using Avalonia.Controls;
using Avalonia.Interactivity;
using Microsoft.EntityFrameworkCore;
using MosaicaApp.Data;
using MosaicaApp.Services;
using System.Linq;
using System.Threading.Tasks;

namespace MosaicaApp;

public partial class ProductPage : UserControl
{
    private readonly AppDbContext _ctx = App.dbContext!;
    public Product? SelectedProduct { get; set; }

    public ProductPage()
    {
        InitializeComponent();
        DataContext = this;
        LoadData();
    }

    private async Task LoadData()
    {
        var list = await _ctx.Products
            .Include(p => p.Type)
            .AsNoTracking()
            .OrderBy(p => p.Id)
            .ToListAsync();

        foreach (var p in list)
        {
            p.Cost = App.GetProductCost(p.Id);
        }

        MainListBox.ItemsSource = list;
    }

    private async void Add_Click(object? s, RoutedEventArgs e)
    {
        var win = new AddAndEditProduct();
        if (await win.ShowDialog<bool>(VisualRoot as Window ?? new Window()))
            await LoadData();
    }

    private async void Edit_Click(object? s, RoutedEventArgs e)
    {
        if (SelectedProduct == null)
        {
            await MessageBoxHelper.Show("Выберите продукт!", VisualRoot as Window);
            return;
        }

        var win = new AddAndEditProduct(SelectedProduct);
        if (await win.ShowDialog<bool>(VisualRoot as Window ?? new Window()))
            await LoadData();
    }

    private async void Delete_Click(object? s, RoutedEventArgs e)
    {
        if (SelectedProduct == null)
        {
            await MessageBoxHelper.Show("Выберите продукт!", VisualRoot as Window);
            return;
        }
        _ctx.Products.Remove(SelectedProduct);
        await _ctx.SaveChangesAsync();
        await MessageBoxHelper.Show("Удалено.", VisualRoot as Window);
        await LoadData();

    }

    private void OpenMaterials_Click(object? s, RoutedEventArgs e)
    {
        if (s is Button btn && btn.Tag is int productId)
        {
            if (VisualRoot is Window window && window is MainWindow main)
                main.ContentArea.Content = new MaterialPage(productId);
        }
    }
}
