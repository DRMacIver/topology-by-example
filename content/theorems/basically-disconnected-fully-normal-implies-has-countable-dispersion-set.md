---
name: A space that is basically disconnected and fully normal has a countable dispersion set
kind: implication
hypotheses:
- basically-disconnected
- fully-normal
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.ForbiddenTriples.T627
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T627 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is fully normal](../properties/fully-normal.md), then $X$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

$X$ [is fully T₄](fully-normal-implies-fully-t4.md), [is normal](fully-t4-implies-normal.md), and [is T₁](fully-normal-implies-t1.md). It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is T₀](t1-implies-t0.md), and [is totally separated](zero-dimensional-t0-implies-totally-separated.md). It follows that $X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md).

Thus $X$ [has a countable dispersion set](totally-disconnected-implies-countable-dispersion-set.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is fully normal.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is basically disconnected and has no countable dispersion set.
* [The Euclidean plane](../spaces/plane/index.md) is fully normal and has no countable dispersion set.
