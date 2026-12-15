---
name: A space that is locally connected by embedded arcs and ultraparacompact is weakly first countable
kind: implication
hypotheses:
- locally-embedded-arc-connected
- ultraparacompact
conclusion: weakly-first-countable
status: lean
lean: TopologyByExample.ForbiddenTriples.T573
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T573 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is locally connected by embedded arcs](../properties/locally-embedded-arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is weakly first countable](../properties/weakly-first-countable.md).

## Proof

$X$ [is locally arc connected](locally-embedded-arc-connected-implies-locally-arc-connected.md), [is locally path connected](locally-arc-connected-implies-locally-path-connected.md), and [is locally connected](locally-path-connected-implies-locally-connected.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](locally-embedded-arc-connected-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md), and [is first countable](alexandrov-implies-first-countable.md).

Thus $X$ [is weakly first countable](first-countable-implies-weakly-first-countable.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is locally connected by embedded arcs and is ultraparacompact.
* [The continuum cube](../spaces/continuum-cube/index.md) is locally connected by embedded arcs and is not weakly first countable.
* [Appert space](../spaces/appert-space/index.md) is ultraparacompact and is not weakly first countable.
