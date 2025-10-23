using System;
using System.Collections.Generic;

namespace MosaicaApp.Data;

public partial class MaterialType
{
    public int Id { get; set; }

    public string Name { get; set; } = null!;

    public decimal? LosePercentage { get; set; }

    public virtual ICollection<Material> Materials { get; set; } = new List<Material>();
}
