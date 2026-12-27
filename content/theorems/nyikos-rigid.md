---
name: When every small nonnormal regular separable space embeds in an $\mathbb R$-rigid Nyikos space
kind: general
status: lean
lean: TopologyByExample.Nyikos.rigid_tfae
concerns:
  properties: [regular-hausdorff, separable, normal, first-countable, countably-compact, strongly-connected]
references:
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Theorem 3.5"}
---
## Statement

An [$\mathbb R$-rigid Nyikos space](nyikos-rigid-embedding.md) is a
regular Hausdorff separable first countable countably compact space
on which every continuous real function is constant. The following
are equivalent.

1. The [bounding number](../axioms/bounding-number-aleph-one.md)
   $\mathfrak b$ and [splitting number](../axioms/splitting-number-aleph-one.md)
   $\mathfrak s$ both equal $\mathfrak c$.
2. Every [regular Hausdorff](../properties/regular-hausdorff.md),
   [separable](../properties/separable.md),
   [first countable](../properties/first-countable.md) space which is
   [not normal](../properties/normal.md) and has
   [weight](nyikos-weight.md) less than $\mathfrak c$ embeds in an
   $\mathbb R$-rigid Nyikos space.
3. Every regular Hausdorff separable first countable space which is
   not normal and has cardinality less than $\mathfrak c$ embeds in
   an $\mathbb R$-rigid Nyikos space.

## Proof

*From the cardinal equalities to the weight assertion.* Suppose $X$
satisfies the hypotheses of the second assertion. If $\mathfrak c$
were $\aleph_1$, then $X$ would be second countable and hence
[Lindelöf](second-countable-implies-lindelof.md). As a regular space
it would be [normal](regular-lindelof-implies-normal.md). Thus
$\aleph_1<\mathfrak c$ and the
[embedding theorem under the strict inequality](nyikos-rigid-embedding.md)
applies.

*From weight to cardinality.* The [first countability bound](nyikos-weight.md)
gives $w(X)<\mathfrak c$ whenever $|X|<\mathfrak c$.

*From the cardinality assertion to the cardinal equalities.*
If $\mathfrak c=\aleph_1$, the
[bounds on both cardinal characteristics](bounding-dominating-splitting-numbers.md)
already give the first assertion. Suppose $\aleph_1<\mathfrak c$.
Take any separable first countable zero-dimensional Hausdorff space
$X$ of cardinality less than $\mathfrak c$. Let $N$ be the
[separable first countable nonnormal zero-dimensional Hausdorff space](nyikos-small-nonnormal.md)
of size at most $\aleph_1$. Both spaces are regular by their clopen
bases. The sum $X\sqcup N$ is [regular](sum-regular.md),
[Hausdorff](sum-t2.md), [separable](sum-separable.md),
[first countable](sum-first-countable.md) and of size below
$\mathfrak c$. It cannot be normal, since $N$ is closed in it and
[normality passes to closed subspaces](closed-subspace-normal.md).
The third assertion gives an embedding of the sum into an
$\mathbb R$-rigid Nyikos space. Restricting to $X$ gives exactly
the embedding required by the
[necessary bounds theorem](nyikos-necessary-bounds.md). $\blacksquare$
