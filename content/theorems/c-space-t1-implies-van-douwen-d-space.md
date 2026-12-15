---
name: A space that is a $C$-space and T₁ is a D-space in the sense of van Douwen
kind: implication
hypotheses:
- c-space
- t1
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T160
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T160 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is a $C$-space](../properties/c-space.md) and [is T₁](../properties/t1.md), then $X$ [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

$X$ [is $T_D$](t1-implies-t-d.md), [is Alexandrov](t-d-c-space-implies-alexandrov.md), and [is discrete](alexandrov-t1-implies-discrete.md). Thus $X$ [is a D-space in the sense of van Douwen](discrete-implies-van-douwen-d-space.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is a $C$-space and is T₁.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is a $C$-space and is not a D-space in the sense of van Douwen.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is T₁ and is not a D-space in the sense of van Douwen.
