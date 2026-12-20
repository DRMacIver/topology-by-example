---
name: A disjoint sum is Markov k-Menger iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: markov-k-menger
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.sum_markov_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[Markov $k$-Menger](../properties/markov-k-menger.md) if and only if both summands are.

## Proof

*From summands to the disjoint sum.* Use the [upper Vietoris game](scheduled-upper-vietoris.md)
on the compact subsets of each summand, including the empty set.
Combine the two point strategies by the [Markov region argument](markov-product-regions.md)
with finite choices. The [description of the disjoint sum game](target-games-sum.md)
gives the result.

*From the disjoint sum to the summands.* Project the product of upper spaces
onto either coordinate. Both projections are onto because each family
includes the empty target. Pull offers back and lift each selected set
to a representative of the current offer. The winning rule thus obtained
on each upper space gives the required strategy on its summand.
$\blacksquare$
