---
name: Discrete covers below measurable cardinals at finite cellularity
kind: implication
hypotheses: [submaximal, countably-many-regular-open-sets, below-measurable]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.SubmaximalSpace.sigmaDiscrete_of_regularOpens_below
---
## Statement

Every [submaximal](../properties/submaximal.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
and [cardinality below every measurable cardinal](../properties/below-measurable.md)
is [σ-discrete](../properties/sigma-discrete.md).

## Proof

The [finitely many irreducible components](finite-regular-open-algebra.md)
are hyperconnected and [submaximal](subspace-submaximal.md), hence
[door spaces](submaximal-hyperconnected-imply-door.md). Each has
cardinality below every measurable cardinal, so is
[countable-dimensional](door-below-measurable-implies-countable-dimensional.md)
and therefore [σ-discrete](door-countable-dimensional-imply-sigma-discrete.md).
Their [union](sigma-discrete-unions.md) is σ-discrete. $\blacksquare$
