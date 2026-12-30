---
name: σ-discrete K-analytic spaces are functionally countable
kind: implication
hypotheses: [k-analytic, sigma-discrete]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.CompactlyAnalytic.functionallyCountable_of_sigmaDiscrete
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md)
[K-analytic](../properties/k-analytic.md) space is
[functionally countable](../properties/functionally-countable.md).

## Proof

Intersect a countable cover by discrete subspaces with any compact
subspace $K$. These traces are again discrete, so $K$ is σ-discrete
and therefore [functionally countable](sigma-compact-sigma-discrete-implies-functionally-countable.md).
An uncountable continuous real image of the whole space would
[already be uncountable on some such $K$](k-analytic-uncountable-compact-image.md).
$\blacksquare$
