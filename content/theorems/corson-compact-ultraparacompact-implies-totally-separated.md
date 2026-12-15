---
name: A space that is Corson compact and ultraparacompact is totally separated
kind: implication
hypotheses:
- corson-compact
- ultraparacompact
conclusion: totally-separated
status: lean
lean: TopologyByExample.ForbiddenTriples.T308
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T308 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is Corson compact](../properties/corson-compact.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is totally separated](../properties/totally-separated.md).

## Proof

$X$ [embeds in a topological $W$-group](corson-compact-implies-embeds-in-w-group.md), [is completely regular](embeds-in-w-group-implies-completely-regular.md), and [is ultranormal](ultraparacompact-implies-ultranormal.md). It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is Hausdorff](corson-compact-implies-t2.md).

It follows that $X$ [is sober](t2-implies-sober.md) and [is T₀](sober-implies-t0.md). Thus $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Corson compact and is not totally separated.
* [The Cantor set](../spaces/cantor-set/index.md) is Corson compact and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not totally separated and is ultraparacompact.
