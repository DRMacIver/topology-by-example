---
name: 'Countable $cs^*$-networks for cofinite capture on every row'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.allRowsAt_of_network
---
## Statement

Let $x\in X$. For each countable $D\subseteq X$ containing $x$,
suppose there is a countable family $\mathcal L_D$ of subsets of
$X$ with the following property. Given an open neighbourhood $U$
of $x$ and an infinite $S\subseteq D$ converging to $x$, there is
some $L\in\mathcal L_D$ with $L\subseteq U$ and $L\cap S$ infinite.
Here convergence means that every neighbourhood of $x$ misses only
finitely many points of $S$.

Then [cofinite capture on every row](transversal-all-rows.md) holds
at $x$.

## Proof

By the [disjoint row test](transversal-all-rows.md) it suffices to
consider pairwise disjoint countably infinite sets $S_n$ converging
to $x$. Suppose each thinning admits a set converging to $x$ and
meeting every thinned row. Choosing one point of this set in each thinned row
gives a full transversal converging to $x$.

All the thinnings use points of the single countable set
$$
 D=\{x\}\cup\bigcup_{n\in\mathbb N}S_n.
$$
Use the family $\mathcal L_D$ for this $D$. It is exactly a countable
$cs^*$-network at $x$ on $D$, so the
[network theorem for disjoint rows](transversal-network-full.md)
gives a single set converging to $x$ and containing all but finitely
many points of every original row. $\blacksquare$

In particular, if every countable subspace has
[countable $cs^*$-character](transversal-network-tests.md), cofinite
capture on every row holds throughout $X$. Indeed, take a countable
$cs^*$-network at $x$ in $D$. An open neighbourhood $U$ in $X$
restricts to the open neighbourhood $U\cap D$ in $D$, and a subset
of $D$ converging to $x$ in $X$ also converges to $x$ in $D$.
Thus the network in $D$ works as $\mathcal L_D$.

If $X$ itself has countable $cs^*$-character, a single countable
$cs^*$-network at $x$ works for every $D$ containing $x$.
