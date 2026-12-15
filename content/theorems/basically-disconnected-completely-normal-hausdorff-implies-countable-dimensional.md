---
name: A space that is basically disconnected and completely normal Hausdorff is countable-dimensional
kind: implication
hypotheses:
- basically-disconnected
- completely-normal-hausdorff
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T316
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T316 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is completely normal Hausdorff](../properties/completely-normal-hausdorff.md), then $X$ [is countable-dimensional](../properties/countable-dimensional.md).

## Proof

$X$ [is completely normal](completely-normal-hausdorff-implies-completely-normal.md), [is normal](completely-normal-implies-normal.md), and [is Hausdorff](completely-normal-hausdorff-implies-t2.md). It follows that $X$ [is R₁](t2-implies-r1.md), [is R₀](r1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md) and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). Thus $X$ [is countable-dimensional](zero-dimensional-implies-countable-dimensional.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is completely normal Hausdorff.
* [The Scott topology on the real line](../spaces/real-scott/index.md) is basically disconnected and is not countable-dimensional.
* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is completely normal Hausdorff and is not countable-dimensional.
