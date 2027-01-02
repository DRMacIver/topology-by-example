---
name: "A compact space attaining the bounds for failure of the full transversal dichotomy"
kind: general
concerns:
  properties: [compact, t2, separable, hereditarily-realcompact, finite-cantor-bendixson-rank, strongly-frechet-urysohn, countable-strong-fan-tightness, alpha-3, alpha-2, partial-transversal-dichotomy, full-transversal-dichotomy]
  spaces: [tagged-level-compactum]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.ZFC.exists_sharp
---
## Statement

For a cardinal $\kappa$ write $(\ast_\kappa)$ for the following
conditions on a space $X$. Primes denote successive
[Cantor–Bendixson derivatives](../glossary/cantor-bendixson-derivative.md).

* $X$ is compact, Hausdorff, separable and
  [hereditarily realcompact](../properties/hereditarily-realcompact.md).
* $|X|=|X'|=\kappa$ and $X'''=\varnothing$.
* $X$ is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md),
  has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  and satisfies [$\alpha_3$](../properties/alpha-3.md) and the
  [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
* $X$ fails both [$\alpha_2$](../properties/alpha-2.md) and the
  [full transversal dichotomy](../properties/full-transversal-dichotomy.md).
  There is a point $x$ with $X''=\{x\}$ at which both fail.

For the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$, there exists a space satisfying $(\ast_{\mathfrak b})$
with
$$
\psi(X')=\chi(X')=\mathfrak b.
$$
Here $\psi$ denotes [pseudocharacter](full-transversal-local-bounds.md)
and $\chi$ denotes [character](../spaces/tagged-level-compactum/results/character.md).

## Proof

Take the [tagged level compactum](../spaces/tagged-level-compactum/index.md).
It is [compact](../spaces/tagged-level-compactum/compact.md),
[Hausdorff](../spaces/tagged-level-compactum/t2.md),
[separable](../spaces/tagged-level-compactum/separable.md) and
[hereditarily realcompact](../spaces/tagged-level-compactum/hereditarily-realcompact.md).

*The selections.* It has [strong Fréchet selection and countable strong
fan tightness](../spaces/tagged-level-compactum/strongly-frechet-urysohn.md)
and [satisfies $\alpha_3$ and the partial dichotomy](../spaces/tagged-level-compactum/alpha-3.md).
At $\infty$ the levels on the first tag
[violate the full dichotomy](../spaces/tagged-level-compactum/full-transversal-dichotomy.md)
and the columns on the second tag
[violate $\alpha_2$](../spaces/tagged-level-compactum/alpha-2.md).

*The derivatives.* The [derivative calculation](../spaces/tagged-level-compactum/results/derivatives.md)
gives $|X|=|X'|=\mathfrak b$ and $X''=\{\infty\}$, so $X'''$ is empty.
The [character calculation](../spaces/tagged-level-compactum/results/character.md)
gives $\psi(X')=\chi(X')=\mathfrak b$. Thus the space attains the
[compact lower bounds](full-transversal-compact-bounds.md). $\blacksquare$
