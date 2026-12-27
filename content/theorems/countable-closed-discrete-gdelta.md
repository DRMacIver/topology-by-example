---
name: 'Countable closed discrete sets of $G_\delta$ points'
kind: general
status: lean
lean: TopologyByExample.ThinDeletion.countable_gdelta
concerns:
  properties: [countably-metacompact, gdelta-points]
---
## Statement

Let $D$ be a countable closed discrete subspace of a
[countably metacompact](../properties/countably-metacompact.md)
space $X$. If every point of $D$ is a
[$G_\delta$ point](../properties/gdelta-points.md) of $X$,
then $D$ is a $G_\delta$ in $X$.

## Proof

The empty set is open. Otherwise enumerate $D$ with repetitions
allowed, and let $B_n$ consist of its first $n+1$ terms. The
tails $D\setminus B_n$ are closed in $X$ since every subset
of $D$ is relatively closed and $D$ is closed. They decrease
to the empty set, so they have
[open supersets with empty intersection](countably-metacompact-decreasing-closed-sets.md),
say $G_n$. Then
$$
  D=\bigcap_n(B_n\cup G_n).
$$
Indeed, each term contains $D$, and a point outside $D$ misses
some $G_n$ and also $B_n$. Each $B_n$ is a finite union of
$G_\delta$ sets, so each term is $G_\delta$. $\blacksquare$
