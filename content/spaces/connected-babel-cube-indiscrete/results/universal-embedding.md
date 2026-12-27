---
name: Subspaces of the product with the indiscrete continuum
order: 2
status: lean
lean: TopologyByExample.FullBabelSubspaces.connectedBabel
---
## Statement

A space $X$ embeds in $\mathcal{C} \times I$ if and only if it is second countable
and has cardinality at most $\mathfrak{c}$.

## Proof

The [connected Babel cube](../../connected-babel-cube/index.md) is second countable and
has cardinality $\mathfrak{c}$. Its product with $I$ has the same cardinality,
and taking products of basic open sets with the whole of $I$ gives a countable
base. Both bounds pass to subspaces.

Conversely, suppose $X$ satisfies both bounds. Identify points of $X$ that
belong to exactly the same open sets, and write $q : X \to Q$ for the
quotient map. Every open set $U$ satisfies $q^{-1}(q(U)) = U$. Thus $q$ is
open, the images of a countable base form a base, and $Q$ is T₀. There is
therefore an [embedding](../../connected-babel-cube/results/universal-embedding.md)
$g : Q \to \mathcal{C}$.

Choose an injection $j : X \to I$. Then $x \mapsto (g(q(x)),j(x))$ is
injective. Its inverse images of open sets are exactly the open sets of $X$,
since $g$ is an embedding, every open set of $X$ comes from $Q$, and $I$
is indiscrete. $\blacksquare$
