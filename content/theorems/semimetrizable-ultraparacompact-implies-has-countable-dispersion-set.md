---
name: A space that is semimetrizable and ultraparacompact has a countable dispersion set
kind: implication
hypotheses:
- semimetrizable
- ultraparacompact
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.ForbiddenTriples.T588
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T588 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is semimetrizable](../properties/semimetrizable.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is symmetrizable](semimetrizable-implies-symmetrizable.md). It follows that $X$ [is T₁](symmetrizable-implies-t1.md), [is R₀](t1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is T₀](t1-implies-t0.md). It follows that $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md) and [is totally disconnected](totally-separated-implies-totally-disconnected.md).

Thus $X$ [has a countable dispersion set](totally-disconnected-implies-countable-dispersion-set.md). $\blacksquare$

## Examples

* [The Euclidean plane](../spaces/plane/index.md) has no countable dispersion set and is semimetrizable.
* [The deleted integer topology](../spaces/deleted-integer/index.md) has no countable dispersion set and is ultraparacompact.
* [The space of rational numbers](../spaces/rationals/index.md) is semimetrizable and is ultraparacompact.
