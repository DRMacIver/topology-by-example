---
name: A closedness criterion in countable dimension
kind: general
concerns:
  properties: [k2-space, countable-dimensional]
status: lean
lean: TopologyByExample.CompactRadialLayers.closed_of_countableDimensional
---
## Statement

Let $X$ be [compactly generated](../properties/k2-space.md) and
[countable-dimensional](../properties/countable-dimensional.md).
A subset $A$ is closed if it satisfies these three conditions.

1. $A$ is sequentially closed.
2. $A\cap C$ is compact for every compact subset $C$ of $X$.
3. Every sequence in $A$ has a subsequence all of whose cluster points in $X$ lie in $A$.

## Proof

Let $f:K\to X$ be continuous with $K$ compact Hausdorff and
$t\in\overline{f^{-1}(A)}$. Choose a minimal closed $D\subseteq X$
such that for every closed neighbourhood $N$ of $t$ the set
$$B_N=A\cap f(N)\cap D$$
is nonempty. Indeed $X$ qualifies, and the intersection of a
descending chain qualifies by compactness of $A\cap f(N)$ for each
$N$. Thus Zorn's lemma applies.

Since $t$ has a basis of closed neighbourhoods, $f(t)\in D$.
For each open $U$ meeting $D$, minimality applied to $D\setminus U$
gives some $B_N\subseteq U$. In particular any two open sets meeting $D$
intersect in $D$, by intersecting their corresponding neighbourhoods.

Even countably many $B_{N_i}$ have a common point. Take $t_n$ in
$\bigcap_{i\le n}N_i$ mapping into $A\cap D$. Pass to a subsequence
whose images have all their cluster points in $A$. A cluster point in
$K$ of this subsequence belongs to every $N_i$, and its image lies
in $A\cap D$.

Suppose $f(t)\notin A$. For each zero-dimensional subspace $L$,
$A\cap D\cap L$ cannot be dense in $D$. Otherwise any two nonempty
relatively open subsets of $A\cap D\cap L$ would intersect. Its clopen
basis would then force all its points to be indistinguishable.
Each would lie in every open set meeting $D$, so a constant sequence
in $A$ would converge to $f(t)$.

Now cover $X$ by countably many such $L$. For each choose an open
set meeting $D$ and missing $A\cap D\cap L$, and within it some $B_N$.
A common point of these $B_N$ would miss the entire cover. Thus
$f(t)\in A$, and compact generation gives closedness. $\blacksquare$
