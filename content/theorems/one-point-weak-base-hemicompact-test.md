---
name: 'Recovering hemicompactness from a weak base and countably compact subspaces'
kind: general
concerns:
  properties: [weakly-first-countable, countably-compact, compact, countably-paracompact, normal, r0, hemicompact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.hemi_of_weak
---
## Statement

Suppose $X$ is either [countably paracompact](../properties/countably-paracompact.md)
or both [normal](../properties/normal.md) and [$R_0$](../properties/r0.md).
Suppose every closed [countably compact](../properties/countably-compact.md)
subset of $X$ is [compact](../properties/compact.md).
If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [weakly first countable](../properties/weakly-first-countable.md),
then $X$ is [hemicompact](../properties/hemicompact.md).

## Proof

Take increasing sets $E_n$ from the
[weak base test](one-point-weak-base-test.md), so that a closed subset of
$X$ is compact precisely when it lies in some $E_n$. Put
$$D_n=\{x\in X:\overline{\{x\}}\subseteq E_n\}.$$
Every compact subset of $X$ has
[compact closure](one-point-countably-compact-cover-test.md),
which therefore lies in some $E_n$. The original compact set then lies
in the corresponding $D_n$. It suffices to show each $\overline{D_n}$
is countably compact, hence compact.

Otherwise, fixing such an $n$, the
[open set construction for selection at infinity](one-point-closed-countably-compact-escape.md)
gives decreasing open sets $G_i$ meeting $D_n$ with
$\bigcap_i\overline{G_i}=\varnothing$. Choose $x_i\in G_i\cap D_n$.
The closure $F$ of $\{x_i:i\in\mathbb N\}$ satisfies
$$F\subseteq\overline{G_i}\cup\bigcup_{j<i}\overline{\{x_j\}}$$
for every $i$. Thus every point of $F$ belongs to some
$\overline{\{x_j\}}$, so $F\subseteq E_n$ and $F$ is compact.
But $F$ meets every member of the decreasing sequence of closed sets
$\overline{G_i}$ with empty intersection, a contradiction.
$\blacksquare$
