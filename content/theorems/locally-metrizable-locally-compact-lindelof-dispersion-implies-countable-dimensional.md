---
name: 'Lindelöf, locally compact, locally metrizable spaces with a countable dispersion set are countable-dimensional'
kind: implication
hypotheses: [has-countable-dispersion-set, locally-metrizable, locally-compact, lindelof]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.LineBridges.countable_dimensional
---
## Statement

A [locally metrizable](../properties/locally-metrizable.md),
[locally compact](../properties/locally-compact.md)
[Lindelöf](../properties/lindelof.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

At each point take a compact neighbourhood inside a metrizable
neighbourhood. The interiors cover the space, so countably many
of these compact metrizable pieces suffice.

The dispersion set restricts to each piece. Thus each piece
[has covering dimension at most one](dispersion-sigma-compact-subspace-dimension.md).
Being compact metrizable, it is also second countable and regular,
so it is [countable-dimensional](finite-dimensional-second-countable-regular-implies-countable-dimensional.md).
The [countable union](countable-dimensional-from-countable-cover.md) of
the pieces is therefore countable-dimensional.
$\blacksquare$
