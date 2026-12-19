---
name: Sequentiality of compactly generated spaces with $G_\delta$ closed sets
kind: implication
hypotheses: [k2-space, gdelta-space]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_of_gdelta
---
## Statement

A [compactly generated](../properties/k2-space.md) space
in which every closed set is a [$G_\delta$](../properties/gdelta-space.md)
is [sequential](../properties/sequential.md).

## Proof

Every compact subspace inherits the property that closed sets are
$G_\delta$. Being Lindelöf, it is thus
[hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md).
Let $A$ be sequentially closed. By the
[compact subspace criterion](compact-subspaces-hereditarily-lindelof-tests.md),
$A\cap C$ is compact for each compact $C$, and every sequence in it has
a subsequence whose cluster points in $C$ lie in $A$.

If $A$ is not closed, take a compact Hausdorff space $K$, a continuous
$f:K\to X$ and $t\in\overline{f^{-1}(A)}$ with $p=f(t)\notin A$.
Put $C=f[K]$. As in the
[minimal closed set argument](compact-tests-countable-dimension.md),
there is a closed $D$ containing $p$ such that any countable family
of open sets each meeting $D$ has a common point in $A\cap C\cap D$.
Indeed, the subsequence step only uses cluster points in $C$, since
the cluster point used is the image of a cluster point in $K$.

Take $x\in A\cap C\cap D$, using just the open set $X$.
Some open neighbourhood $V$ of $p$ misses $x$, since otherwise
the constant sequence at $x$ would converge to $p$.
Write $X\setminus V$ as a countable intersection of open sets.
They all meet $D$ at $x$, and $V$ meets $D$ at $p$.
Yet together they have empty intersection, a contradiction. $\blacksquare$
