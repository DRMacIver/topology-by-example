---
name: A space that is a $k_{\omega,1}$-space and has a σ-locally finite base has countable $\pi$-weight
kind: implication
hypotheses:
- k-omega-1-space
- sigma-locally-finite-base
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.ForbiddenTriples.T417
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T417 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [has a σ-locally finite base](../properties/sigma-locally-finite-base.md), then $X$ [has countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is weakly Lindelöf](lindelof-implies-weakly-lindelof.md). It follows that $X$ [is second countable](weakly-lindelof-sigma-locally-finite-base-implies-second-countable.md).

Thus $X$ [has countable $\pi$-weight](second-countable-implies-countable-pi-weight.md). $\blacksquare$

## Examples

* [The either–or topology](../spaces/either-or/index.md) does not have countable $\pi$-weight and is a $k_{\omega,1}$-space.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) does not have countable $\pi$-weight and has a σ-locally finite base.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and has a σ-locally finite base.
