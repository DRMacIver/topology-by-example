---
name: 'An $\alpha_4$ space whose square and countable power fail $\alpha_4$'
kind: general
concerns:
  properties: [countable, t1, almost-discrete, frechet-urysohn, alpha-4, sequential]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Crossed.one_corner_zfc
---
## Statement

There is a countable $T_1$
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space $X$ with
exactly one nonisolated point. It has [$\alpha_4$](../properties/alpha-4.md)
and [fails $\alpha_3$](../families/paired-alpha-matrices/values/alpha-3.md).
Its square and countable power both fail $\alpha_4$ and
[sequentiality](../properties/sequential.md).

## Proof

Choose [two families of tests](alpha-4-incompatible-labelled-tests.md) on
$\mathbb N^2$ and form the
[matrix space with incompatible diagonals](../families/paired-alpha-matrices/index.md)
by identifying the two corners to a point $o$. Each side is closed,
is [Fréchet–Urysohn](frechet-from-converging-sets.md) and has $\alpha_4$
by the second condition on the tests. The union is Fréchet–Urysohn,
since closure commutes with finite unions, and it has
[$\alpha_4$ by the closed cover argument](alpha-3-4-closed-cover.md).
It fails $\alpha_3$ since either side does. The union is countable.
Deleting any noncorner point leaves a neighbourhood of $o$.
The complement of $\{o\}$ is open since every other point is isolated.
Thus $X$ is $T_1$. The rows converge to $o$.

In the square, pair each cell of one matrix with the corresponding
cell of the other. Every row converges to $(o,o)$. By the
[diagonal subsequence property](alpha-4-subsequence-diagonal.md),
$\alpha_4$ would give a sequence tending to $(o,o)$ with strictly
increasing row indices. Its set of cell indices is infinite and
row-finite. Both projections converge to $o$, making the index set
admissible on both sides, contrary to the third condition on the
tests.

The square embeds in the countable power by
$(x,y)\mapsto(x,y,y,\ldots)$. Since
[$\alpha_4$ passes to subspaces](alpha-properties-hereditary.md),
the power fails it too.

By the third and fourth conditions on the tests, pairing the cells indexed by
$E$ gives a [sequentially closed set that is not closed](../families/paired-alpha-matrices/results/nonsequential-square.md)
in the product of the two sides. This product is closed in the square,
so the square cannot be sequential. Neither can the countable power,
since projection onto the square is a
[quotient map](../families/paired-alpha-matrices/results/nonsequential-power.md).
$\blacksquare$
