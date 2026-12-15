---
name: A space that is a $k_{\omega,1}$-space and locally finite is σ-locally compact
kind: implication
hypotheses:
- k-omega-1-space
- locally-finite
conclusion: sigma-locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T824
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T824 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is locally finite](../properties/locally-finite.md), then $X$ [is σ-locally compact](../properties/sigma-locally-compact.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is Alexandrov](locally-finite-implies-alexandrov.md), and [is locally compact](alexandrov-implies-locally-compact.md). It follows that $X$ [is weakly locally compact](locally-compact-implies-weakly-locally-compact.md).

Thus $X$ [is σ-locally compact](sigma-compact-weakly-locally-compact-implies-sigma-locally-compact.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,1}$-space and is locally finite.
* [Arens space](../spaces/arens-space/index.md) is a $k_{\omega,1}$-space and is not σ-locally compact.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is locally finite and is not σ-locally compact.
