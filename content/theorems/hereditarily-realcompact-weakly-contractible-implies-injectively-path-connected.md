---
name: A space that is hereditarily realcompact and weakly contractible is injectively path connected
kind: implication
hypotheses:
- hereditarily-realcompact
- weakly-contractible
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T127
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T127 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is hereditarily realcompact](../properties/hereditarily-realcompact.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is injectively path connected](../properties/injectively-path-connected.md).

## Proof

$X$ [is realcompact](hereditarily-realcompact-implies-realcompact.md), [is Hausdorff](realcompact-implies-hausdorff.md), and [is path connected](weakly-contractible-implies-path-connected.md). Thus $X$ [is injectively path connected](hausdorff-path-connected-implies-injectively-path-connected.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is not injectively path connected and is hereditarily realcompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not injectively path connected and is weakly contractible.
* [The real line](../spaces/real-line/index.md) is hereditarily realcompact and is weakly contractible.
