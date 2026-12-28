---
name: Hyperconnected open sets in nodec Lindelöf Σ-spaces
kind: general
concerns:
  properties: [nodec, lindelof-sigma, hyperconnected]
status: lean
lean: TopologyByExample.NodecSpace.countable_outside_part
---
## Statement

In a [nodec](../properties/nodec.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md)
all but countably many points have a
[hyperconnected](../properties/hyperconnected.md) open neighbourhood.

## Proof

Let $O$ be the union of all hyperconnected open sets and put
$R=X\setminus O$. Each point of $R$ is closed, and each compact
set meets $R$ [only finitely often](nodec-compact-hyperconnected.md).
Every nowhere dense set is closed and
[discrete](nodec-iff-nowhere-dense-discrete.md), hence countable
by [Lindelöfness](lindelof-sigma-implies-lindelof.md).

Fix a compact cover and a countable network $\mathcal N$ for
that cover. For each $A\subseteq R$, choose disjoint open sets
$U_A,V_A$ each meeting $A$ in infinitely many points whenever
possible. Otherwise put $U_A=V_A=\varnothing$.

Such a pair with infinite traces exists whenever
$T=\operatorname{int}\overline A$ is nonempty. Indeed $T\subseteq R$,
so $T$ cannot be hyperconnected and contains two disjoint nonempty
open sets. Each meets $A$ in a dense subset of itself. This trace
cannot be finite, since a finite subset of $R$ is closed and
contains no nonempty open set. Such an open set would be finite
with closed points and so would give an isolated point in $R$.

Starting with $W=X$, form a countable family of open sets by
iterating the following operation finitely many times. Choose
$N\in\mathcal N$, put $A=W\cap N\cap R$, take $B=U_A$ or $V_A$,
and replace $W$ by $W\setminus\overline B$. Let $E$ be the union,
over all $A$ arising this way, of the boundaries of $\overline A$
and $\overline{U_A}$. It is countable, as these boundaries are
nowhere dense.

Suppose $x\in R\setminus E$. Fix a member $K$ of the compact
cover containing $x$ and enumerate the members $N_n$ of
$\mathcal N$ containing $K$, with repetitions if necessary.
Take $W_0=X$. At step $n$, given $W_n$ containing $x$, put
$A=W_n\cap N_n\cap R$. Since $x\in A\setminus E$,
$x\in\operatorname{int}\overline A$. Thus both choices of $B$
meet $A$ infinitely often. We can choose one with $x\notin\overline B$.
Indeed if $x\in\overline{U_A}$ then
$x\in\operatorname{int}\overline{U_A}$, which misses
$\overline{V_A}$ by disjointness and openness.

Take $W_{n+1}=W_n\setminus\overline B$ and choose
$y_n\in A\cap B$ outside $K$, possible since $K\cap R$ is finite.
The open sets $W_n\cap B$ used at successive steps are pairwise
disjoint. Hence $D=\{y_n:n\in\mathbb N\}$ is discrete. As in the
[compact case](nodec-compact-hyperconnected.md), a discrete subset
of $R$ is nowhere dense and hence closed. But $X\setminus D$ is
now an open neighbourhood of $K$ containing none of the $N_n$,
contrary to the network property. Thus $R\subseteq E$.
$\blacksquare$
