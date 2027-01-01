---
name: 'Failure of the partial dichotomy on a product of two countable spaces under $\mathfrak b=\mathfrak d$'
kind: general
concerns:
  properties: [countable, t2, frechet-urysohn, almost-discrete, countable-k-network, full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.Band.exists_pair
---
## Statement

Assume $\mathfrak b=\mathfrak d$, where these are the
[bounding and dominating numbers](bounding-dominating-splitting-numbers.md).
There are two countable Hausdorff [Fréchet–Urysohn](../properties/frechet-urysohn.md)
spaces $X$ and $Y$ with the following properties.

* Both spaces are [almost discrete](../properties/almost-discrete.md),
  and $X$ has a [countable $k$-network](../properties/countable-k-network.md).
* Both satisfy the [unrestricted full dichotomy](transversal-overlap.md)
  and the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
* The product $X\times Y$ satisfies the unrestricted full dichotomy
  and fails the partial transversal dichotomy.

## Proof

Use the same grid $D=\mathbb N^3$ in both spaces. The first factor
controls which columns $(n,k)$ a converging set can meet. The second
controls the heights $m$ of its points in those columns.

*The first factor.* Take the
[space of converging columns](transversal-slice.md). It has all
the stated properties of $X$, with nonisolated point $x$ and an
injection $p:D\to X$. For $A\subseteq D$, the image $p[A]$ converges
to $x$ exactly when at each $n$ the points of $A$ use only finitely
many $k$.

*The second factor.* By $\mathfrak b=\mathfrak d$ choose a
[fast dominating scale](transversal-fast-scale.md) $(f_i)_{i<\mathfrak b}$.
Give $Y=D$ the [topology defined by this scale](transversal-band-topology.md).
It is countable, Hausdorff, Fréchet–Urysohn and almost discrete,
with nonisolated point $y=(0,0,0)$. The
[theorem on tails of every row](transversal-band-full.md) gives the
unrestricted full dichotomy, and the
[partial selection theorem](transversal-band-partial.md) gives the
partial dichotomy. With $q:D\to Y$ the identity, $q[A]$ converges to
$y$ exactly when for each $i$ and all sufficiently large $n$,
$$
 (n,k,m)\in A,\quad k\le f_i(n)\quad\Longrightarrow\quad m\le f_i(n+1).
$$

*The product.* These are precisely the
[two convergence tests giving failure](transversal-band-failure.md)
of the partial dichotomy at $(x,y)$. The unrestricted full dichotomy
[passes to the product](transversal-product-overlap.md) since both
factors satisfy it and are nonempty. $\blacksquare$

The [union of the two axes](transversal-square-axes.md) through
$(x,y)$ gives a single space exhibiting the
[same failure on its square](transversal-partial-square.md).

A [different pair of factors](transversal-path-pair.md) gives this
conclusion in ZFC, with the partial dichotomy holding in all finite
powers of each factor.
