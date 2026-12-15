---
name: A space that has a generic point and has a σ-locally finite base is k-Lindelöf
kind: implication
hypotheses:
- has-generic-point
- sigma-locally-finite-base
conclusion: k-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T178
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T178 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has a generic point](../properties/has-generic-point.md) and [has a σ-locally finite base](../properties/sigma-locally-finite-base.md), then $X$ [is k-Lindelöf](../properties/k-lindelof.md).

## Proof

$X$ [is hyperconnected](has-generic-point-implies-hyperconnected.md), [satisfies the countable chain condition](hyperconnected-implies-countable-chain-condition.md), and [is second countable](countable-chain-condition-sigma-locally-finite-base-implies-second-countable.md). Thus $X$ [is k-Lindelöf](second-countable-implies-k-lindelof.md). $\blacksquare$

## Examples

* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) has a generic point and is not k-Lindelöf.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a generic point and has a σ-locally finite base.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not k-Lindelöf and has a σ-locally finite base.
