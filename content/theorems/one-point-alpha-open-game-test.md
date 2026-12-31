---
name: 'Preserving the $\alpha$-properties at infinity by eventual finite selections from $k$-covers'
kind: general
concerns:
  properties: [compact, strategically-k-menger, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.alpha_of_game_opens
---
## Statement

Write $X^*$ for the [one-point compactification](../operators/one-point-compactification.md)
of $X$. Suppose that whenever a countably infinite set $S$ converges
to $\infty$, each [compact](../properties/compact.md) $K\subseteq X$
has an open neighbourhood in $X$ meeting $S$ only finitely.

A *$k$-cover* of $X$ is a family of proper open subsets such that every
compact subset of $X$ lies in a member of the family.
Suppose also that from each sequence of $k$-covers $\mathcal U_n$ of
$X$ one can choose finite $\mathcal V_n\subseteq\mathcal U_n$ so that
every compact set lies in one member of $\mathcal V_n$ for all sufficiently large $n$.

Then each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
passes from $X$ to $X^*$.

## Proof

At ordinary points restrict each given set to the open subspace $X$ and
apply the corresponding property there. Removing $\infty$ from a set costs at most one point.

At infinity let $S_n$ be the given sets. Take $\mathcal U_n$ to be the
family of all open subsets of $X$ meeting $S_n$ finitely. By hypothesis
this is a $k$-cover, and it omits $X$ since $S_n$ is infinite.
Choose $\mathcal V_n$ as in the statement and put
$$A=\bigcup_n\left(S_n\setminus\bigcup\mathcal V_n\right).$$
Every $S_n$ loses only finitely many points. A closed compact subset
$K$ of $X$ is covered by each sufficiently late $\mathcal V_n$, so
only finitely many terms of the union can meet $K$. Each contributes
finitely many points by convergence of the sets $S_n$. Thus $A$
converges to $\infty$ and meets all five requirements. $\blacksquare$

The selection hypothesis on $k$-covers
[holds](eventual-compact-selections.md) when $X$ is
[strategically $k$-Menger](../properties/strategically-k-menger.md).
