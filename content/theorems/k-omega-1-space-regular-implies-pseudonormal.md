---
name: A space that is a $k_{\omega,1}$-space and regular is pseudonormal
kind: implication
hypotheses:
- k-omega-1-space
- regular
conclusion: pseudonormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T260
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T260 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is regular](../properties/regular.md), then $X$ [is pseudonormal](../properties/pseudonormal.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is normal](regular-lindelof-implies-normal.md). Thus $X$ [is pseudonormal](normal-implies-pseudonormal.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is a $k_{\omega,1}$-space and is not pseudonormal.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and is regular.
* [The Thomas plank](../spaces/thomas-plank/index.md) is not pseudonormal and is regular.
