using Avalonia.Controls;
using Avalonia.Interactivity;
using Microsoft.EntityFrameworkCore;
using MosaicaApp.Data;
using MosaicaApp.Services;
using System.Linq;
using System.Threading.Tasks;

namespace MosaicaApp;

public partial class AddAndEditProduct : Window
{
    private readonly AppDbContext _ctx = App.dbContext!;
    public Product Product { get; set; } = new();
    public object? Types => _ctx.ProductTypes.ToList();

    public AddAndEditProduct(Product? product = null)
    {
        InitializeComponent();
        Product = product ?? new Product();
        DataContext = this;
    }
    private async void Save_Click(object? s, RoutedEventArgs e)
    {
        if (string.IsNullOrWhiteSpace(Product.Name))
        {
            await MessageBoxHelper.Show("Введите наименование!", this);
            return;
        }

        if (Product.MinPartnerPrice < 0 || Product.RollWidth < 0)
        {
            await MessageBoxHelper.Show("Значения не могут быть отрицательными!", this);
            return;
        }

        if (Product.Type == null)
        {
            await MessageBoxHelper.Show("Выберите тип продукции!", this);
            return;
        }

        Product.TypeId = Product.Type.Id;
        Product.Type = null;
        if (Product.Id == 0)
            _ctx.Products.Add(Product);
        else
            _ctx.Products.Update(Product);
        await _ctx.SaveChangesAsync();
        Close(true);
    }
}
