---
name: Countable spread from σ-locally finite bases on neighbourhoods
kind: general
concerns:
  properties: [sigma-compact, sigma-locally-finite-base, countable-spread]
status: lean
lean: TopologyByExample.CountableSpread.of_sigmaCompact_of_local_base
---
## Statement

Let $X$ be [σ-compact](../properties/sigma-compact.md). If every point has
a neighbourhood with a [σ-locally finite base](../properties/sigma-locally-finite-base.md),
then $X$ has [countable spread](../properties/countable-spread.md).

## Proof

Let $D$ be a discrete subspace of $X$. It suffices to show that $D\cap K$
is countable for each compact subset $K$ of $X$, since countably many
such sets $K$ cover $X$.

Choose neighbourhoods $T_1,\ldots,T_k$ whose interiors cover $K$, each
with a base $\bigcup_{n\in\mathbb N}\mathcal B_{i,n}$ where each
$\mathcal B_{i,n}$ is locally finite in $T_i$. For each $x\in D\cap K$
and each $i$ with $x\in T_i$, choose $n_i(x)$ so that some member of
$\mathcal B_{i,n_i(x)}$ meets $D$ exactly in $\{x\}$. This is possible
by restricting an open set isolating $x$ in $D$ to $T_i$. Put $n_i(x)=0$
if $x\notin T_i$.

Fix a tuple $(n_1,\ldots,n_k)$ and let $E$ be the set of points in
$D\cap K$ assigned this tuple. For any $y\in K$, take $i$ with $y$ in
the interior of $T_i$. There is a neighbourhood $W$ of $y$ in $T_i$
meeting only finitely many members of $\mathcal B_{i,n_i}$. It is also
a neighbourhood in $X$. Each point of $E\cap W$ is isolated in $D$ by
one of these finitely many members, so $E\cap W$ is finite.

Finitely many such neighbourhoods cover $K$, so $E$ is finite. There
are only countably many tuples. Thus $D\cap K$ is countable. $\blacksquare$
