---
name: A space that is fully normal and ultraparacompact has a countable dispersion set
kind: implication
hypotheses:
- fully-normal
- ultraparacompact
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.ForbiddenTriples.T732
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T732 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is fully normal](../properties/fully-normal.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

$X$ [is fully T₄](fully-normal-implies-fully-t4.md), [is normal](fully-t4-implies-normal.md), and [is T₁](fully-normal-implies-t1.md). It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is ultranormal](ultraparacompact-implies-ultranormal.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is T₀](t1-implies-t0.md). It follows that $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md) and [is totally disconnected](totally-separated-implies-totally-disconnected.md).

Thus $X$ [has a countable dispersion set](totally-disconnected-implies-countable-dispersion-set.md). $\blacksquare$

## Examples

* [The Euclidean plane](../spaces/plane/index.md) is fully normal and has no countable dispersion set.
* [The space of rational numbers](../spaces/rationals/index.md) is fully normal and is ultraparacompact.
* [The deleted integer topology](../spaces/deleted-integer/index.md) has no countable dispersion set and is ultraparacompact.
