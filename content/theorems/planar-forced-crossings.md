---
name: 'A moved point forcing uncountably many disjoint crossings'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.forced_crossings
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) dense complement.
Suppose $f:K\to K$ is continuous without fixed points. Then
there is $x\in K$ such that for all open neighbourhoods $U$ of $x$
and $V$ of $f(x)$, there are uncountably many pairwise disjoint
nonempty subcontinua of $K$ meeting both $U$ and $V$.

## Proof

*Hereditary unicoherence.* Suppose two subcontinua $A,B$ have
intersection separated into nonempty closed pieces $P,Q$.
Choose a continuous real function $u$ on $B$ taking value zero
on $P$ and one on $Q$. Use zero on $A$ and $u$ modulo one on
$B$ to get a continuous circle map on $A\cup B$.
It has a [real lift](planar-lifts-on-subsets.md). On $A$
the lift is a constant integer. On $B$ it differs from $u$
by a constant integer. These requirements are incompatible at
$P$ and $Q$. Thus $K$ is hereditarily unicoherent.

*Finding the point.* The
[fixed point alternative](hereditarily-unicoherent-fixed-alternative.md)
gives a nondegenerate indecomposable subcontinuum $W$ containing
some $x$ and $f(x)$. For any $U,V$ as in the statement, take the
[disjoint crossings](indecomposable-disjoint-crossings.md) inside
$W$ between $U\cap W$ and $V\cap W$.

There are uncountably many [composants](composants-dense.md) in
$W$. Indeed $W$ is second countable, so each composant is a
[countable union of proper compact connected sets](composants-countable-compact-union.md).
These are [nowhere dense](indecomposable-subcontinua-nowhere-dense.md).
Countably many composants could therefore not cover the nonempty
compact Hausdorff [Baire space](../properties/baire.md) $W$.
$\blacksquare$
