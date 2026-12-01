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

Under the [continuum hypothesis](../axioms/ch.md), the space is
[paracompact](../spaces/countable-box-product-reals/results/paracompact-under-ch.md).
It is Hausdorff, so it is then normal by
[normality of Hausdorff paracompact spaces](../theorems/paracompact-t2-implies-normal.md).

The 2015 survey treats these questions as part of the unresolved box-product
problem. No later resolution was found in the literature search completed on
1 December 2026. The positive CH result does not establish independence: a
negative consistent case would also be needed.
