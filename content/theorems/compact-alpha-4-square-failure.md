---
name: 'A separable compact Fréchet space whose square and countable power lose $\alpha_4$'
kind: general
concerns:
  properties: [compact, t2, separable, frechet-urysohn, alpha-3, alpha-4, sequential]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Crossed.Labels.compact_square
---
## Statement

There is a [separable](../properties/separable.md) compact Hausdorff
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space $X$ with
[$\alpha_4$](../properties/alpha-4.md) and without
[$\alpha_3$](../properties/alpha-3.md) such that $X^2$ and
$X^{\mathbb N}$ are [sequential](../properties/sequential.md),
both fail $\alpha_4$ and neither is Fréchet–Urysohn.

## Proof

Use the [labelled maximal almost-disjoint family and reserved rows](alpha-4-incompatible-labelled-tests.md).
For $i=0,1$ let $\mathcal A_i$ consist of all the members given to
side $i$, regarded as subsets of the original $\mathbb N$. Let $K_i$
be the one-point compactification of the [Ψ-space](../families/psi-spaces/index.md)
of $\mathcal A_i$. These spaces are compact Hausdorff. The integers
are dense in each Ψ-space, so together with the point at infinity
they give a countable dense set in $K_i$.

To see that $K_i$ is Fréchet–Urysohn, take $T\subseteq\mathbb N$
which no finite subfamily of $\mathcal A_i$ covers up to finitely
many points. If some member of the opposite family meets $T$ infinitely,
that intersection meets each member of $\mathcal A_i$ finitely.
Otherwise $T$ has finite support, meaning that it meets only finitely
many members of the whole family infinitely, because the opposite
family includes a whole label class. Remove the finitely many members of $\mathcal A_i$
in its support. The remainder is infinite and again meets every member
of $\mathcal A_i$ finitely. This proves the [Fréchet criterion](compact-psi-frechet-test.md).

The [disjoint sum](sum-frechet-urysohn.md) $X=K_0\sqcup K_1$ is
therefore compact Hausdorff, separable and Fréchet–Urysohn. It is
[strongly Fréchet–Urysohn](regular-countably-compact-frechet-urysohn-implies-strongly-frechet-urysohn.md)
and hence has [$\alpha_4$](strongly-frechet-urysohn-implies-alpha-4.md).

Now use the injected matrix $D$ in the integers of each space. Pair
corresponding entries of the two matrices in $K_0\times K_1$.
Each row tends to the pair of points at infinity by the
[convergence test](compact-psi-convergence.md). If this product had
$\alpha_4$, a [diagonal through strictly increasing rows](alpha-4-subsequence-diagonal.md)
would converge to the same pair. Its integer range would then be an
infinite row-finite set admissible on both sides, an impossibility.

The product embeds in the square of $X$, which in turn embeds in the
countable power. Both therefore [fail $\alpha_4$](alpha-properties-hereditary.md).
This also precludes $\alpha_3$ on $X$ by the
[product theorem](product-alpha-3-alpha-4.md). Both powers are compact
Hausdorff, so the same strong Fréchet argument rules out the
Fréchet–Urysohn property. Finally the [square](product-sequential-regular-countably-compact.md)
and [countable power](countable-power-sequential-core-compact.md)
are sequential since $X$ is compact Hausdorff and sequential. $\blacksquare$
