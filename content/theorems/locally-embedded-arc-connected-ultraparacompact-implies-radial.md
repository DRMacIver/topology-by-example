---
name: A space that is locally connected by embedded arcs and ultraparacompact is radial
kind: implication
hypotheses:
- locally-embedded-arc-connected
- ultraparacompact
conclusion: radial
status: lean
lean: TopologyByExample.ForbiddenTriples.T382
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T382 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is locally connected by embedded arcs](../properties/locally-embedded-arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is radial](../properties/radial.md).

## Proof

$X$ [is locally arc connected](locally-embedded-arc-connected-implies-locally-arc-connected.md), [is locally path connected](locally-arc-connected-implies-locally-path-connected.md), and [is locally connected](locally-path-connected-implies-locally-connected.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](locally-embedded-arc-connected-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md), and [is first countable](alexandrov-implies-first-countable.md).

It follows that $X$ [is Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md). Thus $X$ [is radial](frechet-urysohn-implies-radial.md). $\blacksquare$

## Examples

* [Radial plane](../spaces/radial-plane/index.md) is locally connected by embedded arcs and is not radial.
* [The empty space](../spaces/empty-space/index.md) is locally connected by embedded arcs and is ultraparacompact.
* [Arens space](../spaces/arens-space/index.md) is not radial and is ultraparacompact.
