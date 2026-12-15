---
name: A space that is Artinian and a $k_{\omega,1}$-space is σ-locally compact
kind: implication
hypotheses:
- artinian
- k-omega-1-space
conclusion: sigma-locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T348
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T348 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is Artinian](../properties/artinian.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [is σ-locally compact](../properties/sigma-locally-compact.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is Alexandrov](artinian-implies-alexandrov.md), and [is locally compact](alexandrov-implies-locally-compact.md). It follows that $X$ [is weakly locally compact](locally-compact-implies-weakly-locally-compact.md).

Thus $X$ [is σ-locally compact](sigma-compact-weakly-locally-compact-implies-sigma-locally-compact.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is Artinian and is a $k_{\omega,1}$-space.
* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) is Artinian and is not σ-locally compact.
* [Arens space](../spaces/arens-space/index.md) is a $k_{\omega,1}$-space and is not σ-locally compact.
