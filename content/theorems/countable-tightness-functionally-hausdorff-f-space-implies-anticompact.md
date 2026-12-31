---
name: Functionally Hausdorff F-spaces of countable tightness are anticompact
kind: implication
hypotheses: [f-space, countable-tightness, functionally-hausdorff]
conclusion: anticompact
status: lean
lean: TopologyByExample.ExtremalTree.anticompact_tight
---
## Statement

Every [functionally Hausdorff](../properties/functionally-hausdorff.md)
[F-space](../properties/f-space.md) of [countable tightness](../properties/countable-tightness.md)
is [anticompact](../properties/anticompact.md).

## Proof

Every compact subspace is Hausdorff and hence normal, and inherits
countable tightness. By the
[finiteness criterion on subspaces](normal-countably-tight-subspaces-of-f-spaces.md)
it is finite. $\blacksquare$
