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
The space is [submetrizable](../spaces/countable-box-product-reals/submetrizable.md),
hence Hausdorff (in particular T₁). Under the continuum hypothesis it is
[paracompact](../spaces/countable-box-product-reals/results/paracompact-under-ch.md).
Paracompactness gives [metacompactness](../theorems/paracompact-implies-metacompact.md)
and [countable paracompactness](../theorems/paracompact-implies-countably-paracompact.md),
and countable paracompactness gives
[countable metacompactness](../theorems/countably-paracompact-implies-countably-metacompact.md).
Because the space is Hausdorff, paracompactness also implies
[normality](../theorems/paracompact-t2-implies-normal.md), and
[normal paracompact spaces are fully T₄](../theorems/normal-paracompact-implies-fully-t4.md).
Since the space is T₁, full T₄ is equivalent here to full normality:
[fully T₄ T₁ spaces are fully normal](../theorems/fully-t4-t1-implies-fully-normal.md)
and [fully normal spaces are fully T₄](../theorems/fully-normal-implies-fully-t4.md).

In ZFC, full T₄ (and hence full normality) implies
[normality](../theorems/fully-t4-implies-normal.md) and
[countable paracompactness](../theorems/fully-t4-implies-countably-paracompact.md),
and both [metacompactness](../theorems/metacompact-implies-countably-metacompact.md)
and [countable paracompactness](../theorems/countably-paracompact-implies-countably-metacompact.md)
imply countable metacompactness. These five questions are weaker than or related to the
[normality and paracompactness](real-box-normality.md) of the countable box product of the
reals; leaving a stronger property unresolved in ZFC does not by itself leave a weaker one
unresolved. Neither a ZFC decision nor a consistent model in which any of the five
properties fails is known for this space.

## Why it matters here

This problem concerns whether the
[countable box product of the reals](../spaces/countable-box-product-reals/index.md) is
[fully normal](../properties/fully-normal.md),
[fully T₄](../properties/fully-t4.md),
[metacompact](../properties/metacompact.md),
[countably paracompact](../properties/countably-paracompact.md), or
[countably metacompact](../properties/countably-metacompact.md).
