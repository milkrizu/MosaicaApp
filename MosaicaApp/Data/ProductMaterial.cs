using System;
using System.Collections.Generic;

namespace MosaicaApp.Data;

public partial class ProductMaterial
{
    public int Id { get; set; }

    public int ProductId { get; set; }

    public int MaterialId { get; set; }

    public decimal? MaterialQty { get; set; }

    public virtual Material Material { get; set; } = null!;

    public virtual Product Product { get; set; } = null!;
}
