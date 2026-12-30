---
name: 'Countable dimension from local compactness, local metrizability and dispersion in a Lindelöf space'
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
Taking together the countably many decompositions gives a countable
cover of the original space by zero-dimensional subspaces.
$\blacksquare$
