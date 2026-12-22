---
name: Ordinals with finite fibres and a homeomorphism of infinite order
kind: general
concerns:
  properties: [artinian, hereditarily-connected, t0, homeomorphism-fixed-point-property,
    nontrivial-point-stabilizers, abelian-homeomorphism-group, torsion-homeomorphism-group,
    countable-homeomorphism-group]
status: lean
lean: TopologyByExample.OrdinalFibres.exists_unbounded_finite
---
## Statement

Let $\alpha$ be an infinite ordinal and $S\subseteq\alpha$ finite. For
each $\xi\in S$ prescribe a positive integer $r_\xi$. There exists a
[hereditarily connected](../properties/hereditarily-connected.md)
[Artinian space](../properties/artinian.md) $X$ of cardinality $|\alpha|$
failing [T₀](../properties/t0.md), with
[indiscrete fibres over $\alpha$](ordinal-indiscrete-fibres.md) satisfying
the following conditions.

* The fibre at $\xi\in S$ has size $r_\xi$. The sizes outside $S$ are
  exactly the integers at least two.
* The homeomorphism group is [uncountable](../properties/countable-homeomorphism-group.md),
  [nonabelian](../properties/abelian-homeomorphism-group.md) and
  [contains an element of infinite order](../properties/torsion-homeomorphism-group.md).
* Every [point stabilizer is nontrivial](../properties/nontrivial-point-stabilizers.md).
  The [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
  holds if and only if $r_\xi=1$ for some $\xi\in S$.

## Proof

Choose distinct indices $\eta_n$ in $\alpha\setminus S$ for $n\in\mathbb N$.
Use the [construction with prescribed sizes](ordinal-indiscrete-fibres-prescribed-sizes.md)
with size $n+2$ at $\eta_n$, size $r_\xi$ at $\xi\in S$ and size two
everywhere else. A union of $|\alpha|$ nonempty pairwise disjoint finite
sets has cardinality $|\alpha|$.

The sizes are unbounded, so simultaneously cycling the points of each
fibre gives a [homeomorphism of infinite order](ordinal-indiscrete-fibres-torsion.md).
There are infinitely many nonsingleton fibres, one of which has three
points. Thus the group is uncountable and nonabelian and all point
stabilizers are nontrivial. The only singleton fibres are those
prescribed in $S$, giving the fixed-point criterion. $\blacksquare$
