---
name: A space that is $LC$ and linearly orderable is locally arc connected
kind: implication
hypotheses:
- lc
- linearly-orderable
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T335
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T335 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is linearly orderable](../properties/linearly-orderable.md), then $X$ [is locally arc connected](../properties/locally-arc-connected.md).

## Proof

$X$ [is Hausdorff](linearly-orderable-implies-t2.md) and [is locally path connected](lc-implies-locally-path-connected.md). Thus $X$ [is locally arc connected](hausdorff-locally-path-connected-implies-locally-arc-connected.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) is $LC$ and is linearly orderable.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is $LC$ and is not locally arc connected.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is linearly orderable and is not locally arc connected.
