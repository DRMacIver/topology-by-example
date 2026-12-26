---
name: Compact neighbourhoods in locally Hausdorff Rothberger spaces without isolated points
kind: implication
hypotheses:
- locally-hausdorff
- rothberger
- ~has-isolated-point
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.CoverGames.nowhere_of_locallyHausdorff
---
## Statement

A [locally Hausdorff](../properties/locally-hausdorff.md)
[Rothberger](../properties/rothberger.md) space without
[isolated points](../properties/has-isolated-point.md) is
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

If a compact subspace had nonempty interior, that interior would have an
isolated point by the
[compact subset theorem](locally-hausdorff-rothberger-compact-subspaces.md).
This point would be isolated in the whole space, a contradiction. $\blacksquare$
