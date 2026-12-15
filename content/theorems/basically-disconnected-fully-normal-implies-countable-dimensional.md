---
name: A space that is basically disconnected and fully normal is countable-dimensional
kind: implication
hypotheses:
- basically-disconnected
- fully-normal
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T475
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T475 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is fully normal](../properties/fully-normal.md), then $X$ [is countable-dimensional](../properties/countable-dimensional.md).

## Proof

$X$ [is fully T₄](fully-normal-implies-fully-t4.md), [is normal](fully-t4-implies-normal.md), and [is T₁](fully-normal-implies-t1.md). It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). Thus $X$ [is countable-dimensional](zero-dimensional-implies-countable-dimensional.md). $\blacksquare$

## Examples

* [The Scott topology on the real line](../spaces/real-scott/index.md) is basically disconnected and is not countable-dimensional.
* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is fully normal.
* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is not countable-dimensional and is fully normal.
