---
name: A space that is an $\aleph$-space and weakly contractible is arc connected
kind: implication
hypotheses:
- aleph-space
- weakly-contractible
conclusion: arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T649
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T649 _ _ h1 hn h2)
---
## Statement

If a space $X$ [is an $\aleph$-space](../properties/aleph-space.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is arc connected](../properties/arc-connected.md).

## Proof

$X$ [is regular Hausdorff](aleph-space-implies-regular-hausdorff.md), [is Hausdorff](regular-hausdorff-implies-t2.md), and [is path connected](weakly-contractible-implies-path-connected.md). Thus $X$ [is arc connected](hausdorff-path-connected-implies-arc-connected.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is an $\aleph$-space and is not arc connected.
* [The real line](../spaces/real-line/index.md) is an $\aleph$-space and is weakly contractible.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not arc connected and is weakly contractible.
