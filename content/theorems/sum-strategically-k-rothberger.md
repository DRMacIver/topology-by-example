---
name: A disjoint sum is strategically k-Rothberger iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: strategically-k-rothberger
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.sum_history_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[strategically $k$-Rothberger](../properties/strategically-k-rothberger.md) if and only if both summands are.

## Proof

*From summands to the disjoint sum.* Use the [upper Vietoris game](scheduled-upper-vietoris.md)
on the compact subsets of each summand, including the empty set.
Combine the two point strategies by the [tree of plays](strategic-product-play.md)
with one choice per turn. The [description of the disjoint sum game](target-games-sum.md)
gives the result.

*From the disjoint sum to the summands.* Project the product of upper spaces
onto either coordinate. Both projections are onto because each family
includes the empty target. Pull offers back and lift each selected set
to a representative of the current offer. The winning rule thus obtained
on each upper space gives the required strategy on its summand.
$\blacksquare$
