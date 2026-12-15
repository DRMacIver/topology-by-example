---
name: A space that is completely normal Hausdorff and weakly contractible is arc connected
kind: implication
hypotheses:
- completely-normal-hausdorff
- weakly-contractible
conclusion: arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T162
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T162 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is completely normal Hausdorff](../properties/completely-normal-hausdorff.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is arc connected](../properties/arc-connected.md).

## Proof

$X$ [is Hausdorff](completely-normal-hausdorff-implies-t2.md) and [is path connected](weakly-contractible-implies-path-connected.md). Thus $X$ [is arc connected](hausdorff-path-connected-implies-arc-connected.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is not arc connected and is completely normal Hausdorff.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not arc connected and is weakly contractible.
* [The real line](../spaces/real-line/index.md) is completely normal Hausdorff and is weakly contractible.
