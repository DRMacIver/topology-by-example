---
name: A space that is ultraparacompact and has unique sequential limits has a countable dispersion set
kind: implication
hypotheses:
- ultraparacompact
- unique-sequential-limits
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.ForbiddenTriples.T266
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T266 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is ultraparacompact](../properties/ultraparacompact.md) and [has unique sequential limits](../properties/unique-sequential-limits.md), then $X$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](unique-sequential-limits-implies-t1.md). It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md).

It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is T₀](t1-implies-t0.md), and [is totally separated](zero-dimensional-t0-implies-totally-separated.md). It follows that $X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md).

Thus $X$ [has a countable dispersion set](totally-disconnected-implies-countable-dispersion-set.md). $\blacksquare$

## Examples

* [The deleted integer topology](../spaces/deleted-integer/index.md) has no countable dispersion set and is ultraparacompact.
* [The Euclidean plane](../spaces/plane/index.md) has no countable dispersion set and has unique sequential limits.
* [The space of rational numbers](../spaces/rationals/index.md) is ultraparacompact and has unique sequential limits.
