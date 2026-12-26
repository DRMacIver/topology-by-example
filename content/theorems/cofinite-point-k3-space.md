---
name: Compact Hausdorff tests at a cofinite point
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.t2, ~arg1.k1-space, result.k3-space]
  - [~result.k3-space, arg1.k3-space]
status: lean
lean: TopologyByExample.CofinitePoint.kThree
lean_proof: >-
  ⟨fun _ _ ↦ TopologyByExample.CofinitePoint.kThree,
  fun _ ↦ TopologyByExample.CompactTests.KThree.of_isOpenEmbedding
    TopologyByExample.CofinitePoint.openEmbedding⟩
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ of
a [Hausdorff](../properties/t2.md) [$k_1$-space](../properties/k1-space.md)
is a [$k_3$-space](../properties/k3-space.md), and whenever $E(X)$ is a
$k_3$-space so is $X$.

## Proof

*From $X$ to $E(X)$.* Suppose $A\subseteq E(X)$ has closed trace on
every compact Hausdorff subspace. All compact subspaces of $X$ are
Hausdorff, so $A\cap X$ is closed in $X$. If $A$ contains the new point
$p$, its complement is therefore open in $X$ and in $E(X)$.

Suppose $p\notin A$. If $A$ is infinite, choose a sequence of
[pairwise disjoint nonempty open subsets](infinite-hausdorff-disjoint-open-sequence.md)
of $A$ and one point $a_n$ from each. The set
$K=\{p\}\cup\{a_n:n\in\mathbb N\}$ is
[compact](cofinite-point-compact.md). Each $a_n$ is isolated in $K$
because $X$ is open in $E(X)$. Its singleton is also closed, since
$E(X)$ is [T₁](cofinite-point-t1.md). Thus $K$ is Hausdorff.
Every neighbourhood of $p$ contains all but finitely many $a_n$,
contrary to closedness of $K\cap A$ in $K$. Hence $A$ is finite and
closed.

*From $E(X)$ to $X$.* The original space is an
[open subspace of a $k_3$-space](open-subspace-k3-space.md). $\blacksquare$
