using Avalonia;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Markup.Xaml;
using Microsoft.EntityFrameworkCore;
using MosaicaApp.Data;
using System.Linq;
using System.Threading.Tasks;

namespace MosaicaApp;

public partial class MaterialPage : UserControl
{
    private readonly AppDbContext _ctx = App.dbContext!;
    private readonly int _productId;

    public MaterialPage(int productId)
    {
        InitializeComponent();
        _productId = productId;
        LoadData();
    }

    private async void LoadData()
    {
        var list = await _ctx.ProductMaterials
            .Where(pm => pm.ProductId == _productId)
            .Include(pm => pm.Material)!.ThenInclude(m => m!.Type)
            .AsNoTracking()
            .Select(pm => new
            {
                Name = pm.Material!.Name,
                TypeName = pm.Material.Type != null ? pm.Material.Type.Name : "",
                Qty = pm.MaterialQty ?? 0m
            })
            .ToListAsync();

        MaterialList.ItemsSource = list;
    }
}