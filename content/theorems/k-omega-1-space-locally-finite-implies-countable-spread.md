---
name: A space that is a $k_{\omega,1}$-space and locally finite has countable spread
kind: implication
hypotheses:
- k-omega-1-space
- locally-finite
conclusion: countable-spread
status: lean
lean: TopologyByExample.ForbiddenTriples.T179
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T179 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is locally finite](../properties/locally-finite.md), then $X$ [has countable spread](../properties/countable-spread.md).

## Proof

$X$ [is locally countable](locally-finite-implies-locally-countable.md), [is σ-compact](k-omega-1-space-implies-sigma-compact.md), and [is Lindelöf](sigma-compact-implies-lindelof.md). It follows that $X$ [is countable](locally-countable-lindelof-implies-countable.md) and [is hereditarily Lindelöf](countable-implies-hereditarily-lindelof.md).

Thus $X$ [has countable spread](hereditarily-lindelof-implies-countable-spread.md). $\blacksquare$

## Examples

* [The either–or topology](../spaces/either-or/index.md) does not have countable spread and is a $k_{\omega,1}$-space.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) does not have countable spread and is locally finite.
* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,1}$-space and is locally finite.
