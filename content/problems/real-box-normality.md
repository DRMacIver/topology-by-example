---
name: Normality and paracompactness of the real box product
origin: literature
status: open
axioms: [ch]
properties: [normal, paracompact]
cells:
  - {space: countable-box-product-reals, property: normal}
  - {space: countable-box-product-reals, property: paracompact}
lean:
  - declaration: TopologyByExample.BoxRealPower.paracompact_of_ch
    statement: Under the continuum hypothesis, the countable box product of the reals is paracompact.
references:
  - {source: steen-seebach-2e, locator: "Example 109 and Appendix note 109"}
  - {source: roitman-williams-2015-box-products, locator: "Sections 1.1–1.4"}
---
## Statement

Is the [countable box product of the reals](../spaces/countable-box-product-reals/index.md)
[normal](../properties/normal.md) in ZFC, and is it
[paracompact](../properties/paracompact.md) in ZFC?

## What is known

The [countable box product of the reals](../spaces/countable-box-product-reals/index.md)
is [completely regular](../spaces/countable-box-product-reals/completely-regular.md) and
[submetrizable](../spaces/countable-box-product-reals/submetrizable.md) (in particular
Hausdorff), and it is
[not completely normal](../spaces/countable-box-product-reals/completely-normal.md) (hence
not perfectly normal, since
[perfectly normal spaces are completely normal](../theorems/perfectly-normal-implies-completely-normal.md)).
Because the space is Hausdorff, paracompactness implies normality here by the theorem that
[paracompact Hausdorff spaces are normal](../theorems/paracompact-t2-implies-normal.md).

Under the [continuum hypothesis](../axioms/ch.md), the space is
[paracompact](../spaces/countable-box-product-reals/results/paracompact-under-ch.md), and
hence normal.

Both questions belong to the open box-product problem in the literature: it is unknown
whether normality or paracompactness holds in ZFC, or whether either fails in some model
of ZFC. In particular, the positive result under the continuum hypothesis does not
establish independence, which would also require a consistent model in which the property
fails. Related covering properties of the same space are treated separately under
[further covering properties of the real box product](real-box-covering-properties.md).

## Why it matters here

This problem concerns whether the
[countable box product of the reals](../spaces/countable-box-product-reals/index.md) is
[normal](../properties/normal.md) and whether it is
[paracompact](../properties/paracompact.md).
