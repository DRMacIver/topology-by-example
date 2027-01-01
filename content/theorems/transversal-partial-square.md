---
name: 'Failure of the partial dichotomy on a countable square under $\mathfrak b=\mathfrak d$'
kind: general
concerns:
  properties: [countable, t2, frechet-urysohn, almost-discrete, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Transversal.Band.exists_square
---
## Statement

Assume $\mathfrak b=\mathfrak d$, where these are the
[bounding and dominating numbers](bounding-dominating-splitting-numbers.md).
There is a countable Hausdorff [Fréchet–Urysohn](../properties/frechet-urysohn.md)
[almost discrete](../properties/almost-discrete.md) space $Z$ with
the following properties.

* $Z$ satisfies the [unrestricted full dichotomy](transversal-overlap.md)
  and the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md),
  and [fails $\alpha_4$](../properties/alpha-4.md).
* Both $Z\times Z$ and $Z^{\mathbb N}$ satisfy the unrestricted full
  dichotomy.
* The square $Z\times Z$ fails the partial transversal dichotomy,
  as does $Z^I$ for every set $I$ with at least two elements.

## Proof

*The space and its square.* Under $\mathfrak b=\mathfrak d$ there
are [two countable factors](transversal-partial-pair.md) with both
dichotomies whose product fails the partial one. Both factors are
Hausdorff, Fréchet–Urysohn and almost discrete. The
[union of the two axes](transversal-square-axes.md) gives a space
$Z$ with these same properties and both dichotomies, whose square
fails the partial dichotomy.

If $Z$ had $\alpha_4$, the partial dichotomy would
[give $\alpha_3$](alpha-4-partial-transversal-dichotomy-implies-alpha-3.md).
Since $Z$ is nonempty, the
[product theorem with an $\alpha_3$ factor](transversal-partial-product.md)
would then give the partial dichotomy on $Z\times Z$, a contradiction.

*The powers.* The unrestricted full dichotomy passes to both
[binary products](transversal-product-overlap.md) and
[countable products](transversal-small-overlap.md).
For the partial dichotomy, fix distinct $a,b\in I$. Map
$(u,v)\in Z\times Z$ to the point of $Z^I$ taking the value $u$ at
$a$ and $v$ everywhere else. Its coordinate functions are projections,
so the map is continuous. Projection to $a,b$ gives a continuous
left inverse. Hence it embeds the square. The partial dichotomy is
[hereditary](subspace-partial-transversal.md), so it fails on $Z^I$.
$\blacksquare$

A [construction from two grids of binary words](transversal-path-square.md)
gives the same separation in ZFC. It also gives the exact threshold
$\mathfrak b$ for the full dichotomy on powers.
