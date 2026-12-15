---
name: A space that is locally connected by embedded arcs and ultraparacompact is Urysohn
kind: implication
hypotheses:
- locally-embedded-arc-connected
- ultraparacompact
conclusion: urysohn
status: lean
lean: TopologyByExample.ForbiddenTriples.T174
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T174 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is locally connected by embedded arcs](../properties/locally-embedded-arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is Urysohn](../properties/urysohn.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](locally-embedded-arc-connected-implies-t1.md). It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md). Thus $X$ [is Urysohn](functionally-hausdorff-implies-urysohn.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is locally connected by embedded arcs and is ultraparacompact.
* [The double origin plane](../spaces/double-origin-plane/index.md) is locally connected by embedded arcs and is not Urysohn.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is ultraparacompact and is not Urysohn.
