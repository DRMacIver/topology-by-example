---
name: Discrete covers of countable-dimensional submaximal spaces with finite cellularity
kind: implication
hypotheses: [submaximal, countably-many-regular-open-sets, countable-dimensional]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.SubmaximalSpace.sigmaDiscrete_of_regularOpens_dimensional
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[submaximal](../properties/submaximal.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [σ-discrete](../properties/sigma-discrete.md).

## Proof

There are [finitely many irreducible components](finite-regular-open-algebra.md).
Each is hyperconnected and inherits
[submaximality](subspace-submaximal.md) and
[countable dimension](subspace-countable-dimensional.md). Hence each
is a [door space](submaximal-hyperconnected-imply-door.md) and is
therefore [σ-discrete](door-countable-dimensional-imply-sigma-discrete.md).
Their [union](sigma-discrete-unions.md) is σ-discrete. $\blacksquare$
