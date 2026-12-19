---
name: Isomorphic Fréchet–Urysohn group topologies with joins of uncountable tightness
kind: general
concerns:
  properties: [admits-topological-group-structure, frechet-urysohn, alpha-1, countable-tightness, t2, first-countable]
status: lean
lean: TopologyByExample.FrechetJoin.exists_family
---
## Statement

Let $|I|=\kappa$ be uncountable. One abelian group of size $\kappa$
admits mutually isomorphic Hausdorff Fréchet–Urysohn $\alpha_1$ group
topologies $\tau_A$, one for each $A\subseteq I$, all refining a common
first-countable Hausdorff group topology. The joins are ordered by
inclusion of the indexing families. Every topology between the join of
any two distinct members and the full join fails
[countable $o$-tightness](tight-implies-o-tight.md).

## Proof

Use the group with a [square failing countable $o$-tightness](https://topologybyexample.com/journal/00017/).
It is abelian, Hausdorff and Fréchet–Urysohn, with countably based
traces on countable subsets. Its underlying direct sum of $\aleph_1$
binary planes has size $\aleph_1$. The group $L$ for the
[interpolating homomorphisms](independent-group-tests.md) has size
$\kappa$ by finite support on $\kappa$ pairs of finite sets.
So does the [group $E(L)$](eventual-group-cardinality.md).

The [topologies given by the homomorphisms](eventual-sequence-frechet.md)
are Fréchet–Urysohn and [have the $\alpha_1$ property](eventual-sequence-alpha-one.md).
All include the [pointwise topology](eventual-sequence-coarse.md).
They are [conjugate by automorphisms](independent-group-conjugate.md).
Their [join order](independent-group-join-order.md) follows by
interpolation, and the [interval result](independent-group-interval.md)
gives the failure of countable $o$-tightness. $\blacksquare$
