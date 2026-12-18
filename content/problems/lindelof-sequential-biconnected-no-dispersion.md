---
name: Dispersion points in Lindelöf sequential biconnected spaces
origin: here
literature_search: 'We checked the literature on Miller-type biconnected sets, Lipham’s questions, and sequential bridge-tree constructions, without finding a ZFC construction of a regular Lindelöf sequential biconnected space without a dispersion point or a model ruling out all nonmetrizable examples.'
status: open
axioms: [ch, vidnyanszky-coanalytic-induction]
properties: [regular, t1, lindelof, biconnected, has-dispersion-point, sequential, discrete]
combinations:
  - [regular, t1, lindelof, biconnected, ~has-dispersion-point, sequential, ~discrete]
---
## Statement

Does every non-[discrete](../properties/discrete.md) [regular](../properties/regular.md) [T₁](../properties/t1.md) [Lindelöf](../properties/lindelof.md) [sequential](../properties/sequential.md) [biconnected](../properties/biconnected.md) space have a [dispersion point](../properties/has-dispersion-point.md)?

## What is known

Under the [continuum hypothesis](../axioms/ch.md), [Miller’s biconnected set](../spaces/miller-biconnected-set/index.md) is a nontrivial separable metrizable (hence regular, T₁, Lindelöf, and sequential) biconnected space without a dispersion point. Under [coanalytic transfinite induction](../axioms/vidnyanszky-coanalytic-induction.md), a Polish (hence separable metrizable) counterexample [also exists](../spaces/polish-biconnected-vl/index.md).

In ZFC, dropping sequentiality yields regular T₁ Lindelöf biconnected spaces without a dispersion point, such as the [thin ultrafilter bridge tree](../spaces/thin-bridge-tree/index.md), which is countably tight but not sequential because its bridges rely on a free ultrafilter on $\mathbb{N}$. Dropping the Lindelöf property yields metrizable (hence sequential) ZFC biconnected spaces without a dispersion point, such as the [countable metric bridge tree](../spaces/countable-metric-bridge-tree/index.md), whose test blocks form an uncountable closed discrete family. Whether the separable metrizable case itself can be realised in ZFC is a classical open question; the present question asks whether relaxing metrizability to regularity, T₁ separation, the Lindelöf property, and sequentiality allows a ZFC construction.

## Combinations decided

This question decides whether the following combination of properties is realised by a topological space in ZFC:

* [regular](../properties/regular.md), [T₁](../properties/t1.md), [Lindelöf](../properties/lindelof.md), [biconnected](../properties/biconnected.md), [sequential](../properties/sequential.md), [not discrete](../properties/discrete.md), and [not having a dispersion point](../properties/has-dispersion-point.md).
