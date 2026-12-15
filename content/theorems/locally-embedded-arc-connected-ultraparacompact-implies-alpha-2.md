---
name: A space that is locally connected by embedded arcs and ultraparacompact is $\alpha_{2}$
kind: implication
hypotheses:
- locally-embedded-arc-connected
- ultraparacompact
conclusion: alpha-2
status: lean
lean: TopologyByExample.ForbiddenTriples.T357
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T357 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is locally connected by embedded arcs](../properties/locally-embedded-arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is $\alpha_{2}$](../properties/alpha-2.md).

## Proof

$X$ [is locally arc connected](locally-embedded-arc-connected-implies-locally-arc-connected.md), [is locally path connected](locally-arc-connected-implies-locally-path-connected.md), and [is locally connected](locally-path-connected-implies-locally-connected.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](locally-embedded-arc-connected-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md), and [is first countable](alexandrov-implies-first-countable.md).

It follows that $X$ [is $\alpha_{1}$](first-countable-implies-alpha-1.md) and [is $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md). Thus $X$ [is $\alpha_{2}$](alpha-1-5-implies-alpha-2.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{2}$ and is locally connected by embedded arcs.
* [The sequential fan](../spaces/sequential-fan/index.md) is not $\alpha_{2}$ and is ultraparacompact.
* [The empty space](../spaces/empty-space/index.md) is locally connected by embedded arcs and is ultraparacompact.
