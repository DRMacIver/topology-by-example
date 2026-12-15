---
name: A space that is basically disconnected and normal Hausdorff is countable-dimensional
kind: implication
hypotheses:
- basically-disconnected
- normal-hausdorff
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T872
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T872 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is normal Hausdorff](../properties/normal-hausdorff.md), then $X$ [is countable-dimensional](../properties/countable-dimensional.md).

## Proof

$X$ [is normal](normal-hausdorff-implies-normal.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is R₁](t2-implies-r1.md). It follows that $X$ [is R₀](r1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). Thus $X$ [is countable-dimensional](zero-dimensional-implies-countable-dimensional.md). $\blacksquare$

## Examples

* [The Scott topology on the real line](../spaces/real-scott/index.md) is basically disconnected and is not countable-dimensional.
* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is normal Hausdorff.
* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is not countable-dimensional and is normal Hausdorff.
