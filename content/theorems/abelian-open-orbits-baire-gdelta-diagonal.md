---
name: Hausdorff separation from a Baire argument on open orbits
kind: implication
hypotheses: [open-orbits, abelian-homeomorphism-group, baire, gdelta-diagonal]
conclusion: t2
status: lean
lean: TopologyByExample.OpenOrbitSeparation.hausdorff_of_baire_diagonal
---
## Statement

A [Baire space](../properties/baire.md) with
[open homeomorphism orbits](../properties/open-orbits.md),
[commuting homeomorphisms](../properties/abelian-homeomorphism-group.md)
and a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
is [Hausdorff](../properties/t2.md).

## Proof

Suppose $x,y$ have no disjoint open neighbourhoods. Their open orbits
must meet, so they lie in a common orbit $O$. Choose a homeomorphism
$g$ with $g(x)=y$. For each $z=t(x)$ in $O$, the points $z$ and
$g(z)=t(y)$ also have no disjoint open neighbourhoods.

Write $\Delta_X=\bigcap_n E_n$ with each $E_n$ open in $X^2$.
The sets
$$
D_n=\{z\in O:(z,g(z))\in E_n\}
$$
are open and dense in $O$. Indeed, given a nonempty open $U\subseteq O$,
pick $z\in U$ and an open neighbourhood $V\subseteq U$ of $z$ with
$V\times V\subseteq E_n$. Then $V$ and $g[V]$ must meet. Hence some
$w\in V$ satisfies $g(w)\in V$, giving $w\in U\cap D_n$.

The open subspace $O$ is Baire, so some $z=t(x)$ lies in every $D_n$.
Thus $t(x)=z=g(z)=t(y)$, and injectivity gives $x=y$.
$\blacksquare$
