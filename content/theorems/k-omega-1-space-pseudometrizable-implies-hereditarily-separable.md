---
name: A space that is a $k_{\omega,1}$-space and pseudometrizable is hereditarily separable
kind: implication
hypotheses:
- k-omega-1-space
- pseudometrizable
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.ForbiddenTriples.T463
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T463 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is pseudometrizable](../properties/pseudometrizable.md), then $X$ [is hereditarily separable](../properties/hereditarily-separable.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is weakly Lindelöf](lindelof-implies-weakly-lindelof.md). It follows that $X$ [has a σ-locally finite base](pseudometrizable-implies-sigma-locally-finite-base.md) and [is second countable](weakly-lindelof-sigma-locally-finite-base-implies-second-countable.md).

Thus $X$ [is hereditarily separable](second-countable-implies-hereditarily-separable.md). $\blacksquare$

## Examples

* [The either–or topology](../spaces/either-or/index.md) is not hereditarily separable and is a $k_{\omega,1}$-space.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not hereditarily separable and is pseudometrizable.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and is pseudometrizable.
