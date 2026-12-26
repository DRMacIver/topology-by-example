---
name: Locally Hausdorff Rothberger spaces are punctiform
kind: implication
hypotheses:
- locally-hausdorff
- rothberger
conclusion: punctiform
status: lean
lean: TopologyByExample.CoverGames.punctiform_of_locallyHausdorff
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md)
[Rothberger](../properties/rothberger.md) space is
[punctiform](../properties/punctiform.md).

## Proof

By the [compact subset theorem](locally-hausdorff-rothberger-compact-subspaces.md), each nonempty compact subspace has an isolated point. Its singleton is
also closed, since [local Hausdorffness implies $T_1$](locally-hausdorff-implies-t1.md).
If the subspace is connected this singleton is the whole subspace.
$\blacksquare$
