---
name: A space that is basically disconnected and normal Hausdorff is punctiform
kind: implication
hypotheses:
- basically-disconnected
- normal-hausdorff
conclusion: punctiform
status: lean
lean: TopologyByExample.ForbiddenTriples.T632
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T632 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is normal Hausdorff](../properties/normal-hausdorff.md), then $X$ [is punctiform](../properties/punctiform.md).

## Proof

$X$ [is normal](normal-hausdorff-implies-normal.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is R₁](t2-implies-r1.md). It follows that $X$ [is R₀](r1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is sober](t2-implies-sober.md), and [is T₀](sober-implies-t0.md). It follows that $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md) and [is totally disconnected](totally-separated-implies-totally-disconnected.md).

Thus $X$ [is punctiform](totally-disconnected-implies-punctiform.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is normal Hausdorff.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is basically disconnected and is not punctiform.
* [The circle](../spaces/circle/index.md) is normal Hausdorff and is not punctiform.
