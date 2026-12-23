---
name: 'Compact bounds from a cover by compact $G_\delta$ sets'
kind: general
concerns:
  properties: [t2, k-menger, compact, sigma-relatively-compact]
status: lean
lean: TopologyByExample.ParameterizedHL.compact_bounds
---
## Statement

Let $X$ be a Hausdorff [$k$-Menger](../properties/k-menger.md) space
covered by compact [$G_\delta$ sets](../glossary/g-delta-and-f-sigma-sets.md).
If every open cover of $X$ has a finite subfamily covering $B\subseteq X$,
then some compact subset of $X$ contains $B$.

## Proof

Every sequence in $B$ has its range in a compact subset of $X$.
Otherwise the [escape theorem](compact-escape-k-menger.md)
gives a subsequence and an open cover each member of which contains
only finitely many terms of that subsequence. No finite subfamily
could cover $B$.

Suppose $B$ itself has no compact bound. The family of open sets missing
at least one point of $B$ is a $k$-cover. Indeed, given a compact $K$,
choose $x\in B\setminus K$ and use $X\setminus\{x\}$.
By [$k$-Lindelöfness](k-menger-implies-k-lindelof.md) take a countable
$k$-subcover $(U_n)$, allowing repetitions. Choose $x_n\in B\setminus U_n$.
A compact set containing every $x_n$ would be contained in some $U_n$,
contrary to the choice of $x_n$. $\blacksquare$
