---
name: A space that is Menger and totally separated is a D-space in the sense of van Douwen
kind: implication
hypotheses:
- menger
- totally-separated
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T678
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T678 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is Menger](../properties/menger.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

$X$ [is Hausdorff](totally-separated-implies-t2.md) and [is T₁](t2-implies-t1.md). Thus $X$ [is a D-space in the sense of van Douwen](t1-menger-implies-van-douwen-d-space.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is Menger and is totally separated.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is Menger and is not a D-space in the sense of van Douwen.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is totally separated and is not a D-space in the sense of van Douwen.
