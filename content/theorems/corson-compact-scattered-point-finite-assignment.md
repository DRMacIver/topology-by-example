---
name: Point-finite neighbourhood assignments on scattered Corson compacta
kind: general
concerns: {properties: [corson-compact, scattered, delta-set-space, weakly-sigma-discrete]}
status: lean
lean: TopologyByExample.CompactHausdorff.scattered_corson_pointFinite
---
## Statement

In a [scattered](../properties/scattered.md)
[Corson compact](../properties/corson-compact.md) space $X$ one can choose
an open neighbourhood $U_x$ of each point $x$ so that for each $y$ the set
of indices $\{x:y\in U_x\}$ is finite.

## Proof

Call a subset $A$ of $X$ good if it admits such an assignment by open sets
of $X$, with indices in $A$ and point-finiteness required throughout $X$.
Goodness passes to subsets. Adding one point to a good set preserves
goodness, since one can assign the whole space to the new point.

A point-finite family of good open sets has good union. Within each member
restrict its assignment to that member. At a point of the union take the
union of all neighbourhoods assigned to it. Each $y$ belongs to only finitely
many members, each contributing only finitely many indices at $y$.

Let $E$ be the union of all good open sets. Every compact subset of $E$
is good by a finite subcover. Suppose $E\ne X$ and choose an isolated point
$p$ of $X\setminus E$. As a scattered compact Hausdorff space, $X$ has
a clopen base. Take a clopen neighbourhood $K$ of $p$ with
$K\setminus E=\{p\}$.

Represent $X$ in a product of real lines with each point having countable
support. For each coordinate $\gamma$ and each $n\in\mathbb N$ choose a
clopen set $W_{\gamma,n}$ satisfying
$$
\{x\in K:|x_\gamma-p_\gamma|\ge 1/(n+1)\}
\subseteq W_{\gamma,n}\subseteq\{x\in K:x_\gamma\ne p_\gamma\}.
$$
Such a choice exists by compactness of the left-hand set and the clopen
base. These sets are compact subsets of $E$, hence good. They cover
$K\setminus\{p\}$ and form a point-countable family, since at each $x$
only coordinates in the supports of $x$ and $p$ can occur.

Alster's refinement lemma says that every point-countable family of clopen
subsets of a scattered compact Hausdorff space, whether or not it covers the
space, has a point-finite clopen refinement with the same union. It is the main
step in the proof that
[scattered Corson compacta are Eberlein compact](corson-compact-scattered-implies-eberlein-compact.md).
Apply it to the sets $W_{\gamma,n}$. Each member
is good as a subset of some $W_{\gamma,n}$. Their union is therefore good,
and adding $p$ shows that $K$ is good. This contradicts $p\notin E$.
Thus $E=X$ and compactness gives the required assignment. $\blacksquare$
