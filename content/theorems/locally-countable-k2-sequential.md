---
name: Locally countable compactly generated spaces are sequential
kind: implication
hypotheses: [k2-space, locally-countable]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_of_locallyCountable
---
## Statement

A [compactly generated](../properties/k2-space.md) space
that is [locally countable](../properties/locally-countable.md)
is [sequential](../properties/sequential.md).

## Proof

Every compact subspace is covered by finitely many countable
neighbourhoods, so it is countable and hence hereditarily Lindelöf.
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

For each $x\in A\cap C$ some open neighbourhood of $p$ misses $x$,
since otherwise the constant sequence at $x$ would converge to $p$.
There are only countably many such $x$. The chosen neighbourhoods
all meet $D$ at $p$, but have no common point in $A\cap C$,
a contradiction. $\blacksquare$
