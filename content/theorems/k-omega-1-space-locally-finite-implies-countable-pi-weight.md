---
name: A space that is a $k_{\omega,1}$-space and locally finite has countable $\pi$-weight
kind: implication
hypotheses:
- k-omega-1-space
- locally-finite
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.ForbiddenTriples.T256
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T256 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is locally finite](../properties/locally-finite.md), then $X$ [has countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

$X$ [is locally countable](locally-finite-implies-locally-countable.md), [is σ-compact](k-omega-1-space-implies-sigma-compact.md), and [is Lindelöf](sigma-compact-implies-lindelof.md). It follows that $X$ [is countable](locally-countable-lindelof-implies-countable.md), [is Alexandrov](locally-finite-implies-alexandrov.md), and [is first countable](alexandrov-implies-first-countable.md).

It follows that $X$ [is second countable](countable-first-countable-implies-second-countable.md). Thus $X$ [has countable $\pi$-weight](second-countable-implies-countable-pi-weight.md). $\blacksquare$

## Examples

* [The either–or topology](../spaces/either-or/index.md) does not have countable $\pi$-weight and is a $k_{\omega,1}$-space.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) does not have countable $\pi$-weight and is locally finite.
* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,1}$-space and is locally finite.
