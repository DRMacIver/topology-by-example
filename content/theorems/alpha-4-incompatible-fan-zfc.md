---
name: 'A nonsequential square with countable strong fan tightness from a labelled family'
kind: general
concerns:
  properties: [countable, t1, almost-discrete, frechet-urysohn, alpha-4, sequential, countable-strong-fan-tightness]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Crossed.Labels.realize
---
## Statement

One can choose the [matrix with incompatible diagonals](../families/paired-alpha-matrices/index.md)
so that both its square and its countable power have
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Take the [labelled tests](alpha-4-incompatible-labelled-tests.md) and
the two [compactified Ψ-spaces](compact-alpha-4-square-failure.md)
$K_0,K_1$. Embed each side of the matrix in the corresponding $K_i$
by sending its corner to infinity and every other cell to its
assigned integer.

To verify the embedding it suffices to compare neighbourhoods of the
corner, since every other cell maps to an isolated point.
Each admissible set [converges to infinity](compact-psi-convergence.md)
on the integers, so the map is continuous. Conversely, if $U$ is an
open neighbourhood of the corner, the integers assigned to cells
outside $U$ cannot accumulate at infinity. Otherwise the
[Fréchet test](compact-psi-frechet-test.md) supplies an infinite
admissible set disjoint from $U$. The complement of the closure of
these integers therefore gives a neighbourhood at infinity whose
trace lies inside $U$.

Sending the two sides to the two axes embeds their wedge in
$K_0\times K_1$. Indeed the axes are closed, so a set closed on both
axes is closed in their union. The product is compact Hausdorff and
[sequential](product-sequential-regular-countably-compact.md), hence
[countably tight](sequential-implies-countable-tightness.md).
Its [countable power has countable strong fan tightness](countable-power-strong-fan-tightness-compact-conditions.md).
The matrix power embeds coordinatewise in this power, and the square
embeds in the matrix power by repeating the second coordinate.
Now use [heredity](fan-tightness-hereditary.md). $\blacksquare$

Both powers [fail sequentiality and $\alpha_4$](alpha-4-square-failure.md)
although the matrix is countable, Fréchet–Urysohn and has $\alpha_4$.
