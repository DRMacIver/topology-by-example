---
name: Further covering properties of the real box product
origin: here
literature_search: "A search of surveys and later box-product literature found no ZFC resolution of these individual covering questions; this does not establish that they are open in the literature."
status: open
axioms: [ch]
properties: [fully-normal, fully-t4, metacompact, countably-paracompact, countably-metacompact]
cells:
  - {space: countable-box-product-reals, property: fully-normal}
  - {space: countable-box-product-reals, property: fully-t4}
  - {space: countable-box-product-reals, property: metacompact}
  - {space: countable-box-product-reals, property: countably-paracompact}
  - {space: countable-box-product-reals, property: countably-metacompact}
lean:
  - declaration: TopologyByExample.BoxRealPower.paracompact_of_ch
    statement: Under the continuum hypothesis, the countable box product of the reals is paracompact.
references:
  - {source: roitman-williams-2015-box-products, locator: "Sections 1.1–1.4", note: "Background on normality and paracompactness; not a claim that each weaker question is listed there."}
---
## Statement

Which of [full normality](../properties/fully-normal.md),
[full T₄](../properties/fully-t4.md), [metacompactness](../properties/metacompact.md),
[countable paracompactness](../properties/countably-paracompact.md), and
[countable metacompactness](../properties/countably-metacompact.md) hold in ZFC
for the [countable box product of the reals](../spaces/countable-box-product-reals/index.md)?

## What is known

All five properties hold under the [continuum hypothesis](../axioms/ch.md).
The [conditional paracompactness theorem](../spaces/countable-box-product-reals/results/paracompact-under-ch.md)
gives [metacompactness](../theorems/paracompact-implies-metacompact.md) and
[countable paracompactness](../theorems/paracompact-implies-countably-paracompact.md),
which gives [countable metacompactness](../theorems/countably-paracompact-implies-countably-metacompact.md).
Hausdorff paracompact spaces are normal, and
[normal paracompact spaces are fully T₄](../theorems/normal-paracompact-implies-fully-t4.md).
The space is T₁, so full T₄ is equivalent here to full normality by definition.

These questions are recorded separately from
[normality and paracompactness](real-box-normality.md). An unresolved stronger
property does not imply that a weaker property is unresolved. No unconditional
answer to any of the five questions was obtained in the search, and no negative
consistent case is claimed.
