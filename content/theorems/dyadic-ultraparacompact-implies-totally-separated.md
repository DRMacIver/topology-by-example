---
name: A space that is dyadic and ultraparacompact is totally separated
kind: implication
hypotheses:
- dyadic
- ultraparacompact
conclusion: totally-separated
status: lean
lean: TopologyByExample.ForbiddenTriples.T322
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T322 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is dyadic](../properties/dyadic.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is totally separated](../properties/totally-separated.md).

## Proof

$X$ [is compact](dyadic-implies-compact.md), [is Hausdorff](dyadic-implies-t2.md), and [is realcompact](compact-hausdorff-implies-realcompact.md). It follows that $X$ [is completely regular](realcompact-implies-completely-regular.md), [is ultranormal](ultraparacompact-implies-ultranormal.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md).

It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is sober](t2-implies-sober.md), and [is T₀](sober-implies-t0.md). Thus $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is dyadic and is not totally separated.
* [The Cantor set](../spaces/cantor-set/index.md) is dyadic and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not totally separated and is ultraparacompact.
