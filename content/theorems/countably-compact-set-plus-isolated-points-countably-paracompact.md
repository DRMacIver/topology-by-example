---
name: A countably compact set together with isolated points gives a countably paracompact space
kind: general
status: lean
lean: TopologyByExample.countablyParacompactSpace_of_isCountablyCompact
concerns:
  properties: [countably-paracompact]
---
## Statement

Let $X$ be a space and $K \subseteq X$ a
[countably compact](../properties/countably-compact.md) subset, such that every
point of $X \setminus K$ is isolated. Then $X$ is
[countably paracompact](../properties/countably-paracompact.md).

Here a subset $K$ is countably compact if every countable family of open subsets
of $X$ whose union contains $K$ has a finite subfamily whose union contains $K$;
equivalently, $K$ is countably compact as a subspace, since the open sets of the
subspace $K$ are the traces on $K$ of open sets of $X$.

## Proof

Let $\mathcal{U}$ be a countable open cover of $X$. It covers $K$, so finitely
many members $U_1, \dots, U_k$ of $\mathcal{U}$ cover $K$. Put
$W = U_1 \cup \dots \cup U_k$, an open set containing $K$, and let
$$\mathcal{V} = \{U_1, \dots, U_k\} \cup \bigl\{\{x\} : x \in X \setminus W\bigr\}.$$

*$\mathcal{V}$ is an open cover refining $\mathcal{U}$.* A point
$x \notin W$ is not in $K$, so it is isolated and $\{x\}$ is open. Every point of
$X$ lies in $W$ or in its own singleton. Each $U_i$ is a member of $\mathcal{U}$,
and each singleton $\{x\}$ lies in a member of $\mathcal{U}$ containing $x$.

*$\mathcal{V}$ is locally finite.* If $x \in W$, the neighbourhood $W$ of $x$
meets no singleton $\{y\}$ with $y \notin W$, so it meets at most the $k$ sets
$U_1, \dots, U_k$. If $x \notin W$, the neighbourhood $\{x\}$ of $x$ meets at
most $U_1, \dots, U_k$ and the singleton $\{x\}$ itself. $\blacksquare$

Under these hypotheses $K$ is closed, since its complement is a union of open
singletons.
