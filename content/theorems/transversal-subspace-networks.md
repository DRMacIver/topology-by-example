---
name: 'Countable $cs^*$-character on a family covering convergence'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.CoversConvergence.of_csStar
---
## Statement

Let $\mathcal K$ be a family of subspaces of $X$ that
[covers convergence on countable sets](transversal-full-subspaces.md).
If every member has [countable $cs^*$-character](transversal-network-tests.md),
then $X$ has both the [full](../properties/full-transversal-dichotomy.md)
and the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

Fix $x$ in a countable subspace $D$. Choose the sequence of members
$K_n$ containing $x$ given by the covering condition. For each $n$
take a countable [$cs^*$-network](transversal-network-full.md)
at $x$ in $K_n$. Intersect its members with $D$ and put all the
resulting families together.

This gives a countable $cs^*$-network at $x$ in $D$. Indeed, for
an infinite $A\subseteq D$ converging to $x$ and an open
neighbourhood $U$ of $x$ in $X$, choose $n$ with $A\setminus K_n$
finite. Then $A\cap K_n$ is infinite and converges to $x$ in $K_n$.
The network there has a member contained in $U\cap K_n$ meeting
$A\cap K_n$ infinitely often. Its intersection with $D$ works for
$A$ and $U\cap D$.

Now use the [countable subspace criterion](transversal-network-tests.md). $\blacksquare$
