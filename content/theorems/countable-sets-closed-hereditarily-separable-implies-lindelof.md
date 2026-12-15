---
name: A space that has all countable subsets closed and is hereditarily separable is Lindelöf
kind: implication
hypotheses:
- countable-sets-closed
- hereditarily-separable
conclusion: lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T716
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T716 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is hereditarily separable](../properties/hereditarily-separable.md), then $X$ [is Lindelöf](../properties/lindelof.md).

## Proof

$X$ [has countable spread](hereditarily-separable-implies-countable-spread.md), [satisfies the countable chain condition](countable-spread-implies-countable-chain-condition.md), and [is strongly KC](countable-sets-closed-implies-strongly-kc.md). It follows that $X$ [is KC](strongly-kc-implies-kc-space.md), [has unique sequential limits](kc-implies-unique-sequential-limits.md), and [is T₁](unique-sequential-limits-implies-t1.md).

It follows that $X$ [has countable tightness](hereditarily-separable-implies-countable-tightness.md), [is discrete](t1-countable-sets-closed-countable-tightness-implies-discrete.md), and [is countable](countable-chain-condition-discrete-implies-countable.md). Thus $X$ [is Lindelöf](countable-implies-lindelof.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is hereditarily separable.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has all countable subsets closed and is not Lindelöf.
* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) is hereditarily separable and is not Lindelöf.
