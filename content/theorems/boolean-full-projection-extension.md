---
name: 'Continuous maps extend from subspaces with full small projections'
kind: general
concerns: {properties: [t2, second-countable, compact]}
status: lean
lean: TopologyByExample.StarUltrafilters.Full.extend
references:
  - {source: engelking-1966-cartesian-products, locator: "Theorem 1, p. 224", note: "extension from Σ-products"}
  - {source: reznichenko-tkachenko-2025-korovin-orbits, locator: "Proposition 3.5", note: "real-valued functions on subspaces with full countable projections"}
---
## Statement

Let $K$ be a topological space, $J$ a set and $2=\{0,1\}$ the discrete
space. Let $\kappa$ be an infinite cardinal with $|K|\le\kappa$. A map
$e:X\to K\times 2^J$ has *full projections up to $\kappa$* if $e(X)$
projects onto $K\times 2^F$ for every $F\subseteq J$ of size at most
$\kappa$. Suppose that $e$ has this property and induces the topology of $X$.

Let $Y$ be a [Hausdorff](../properties/t2.md) space with a base of size
at most $\kappa$. For every continuous $f:X\to Y$ there is a continuous
$g:K\times 2^J\to Y$ with $g\circ e=f$ and $g(K\times 2^J)=f(X)$.

## Proof

Every nonempty basic open set meets $e(X)$, since only finitely
many bits need to be specified. Choose
[determining coordinates](boolean-product-dependence.md) $F$ for $f$.
For each $z$ choose $a(z)\in X$ with $e(a(z))$ agreeing with $z$ on
the first coordinate and $F$. Set $g(z)=f(a(z))$. The choice does
not affect this value. In particular $g\circ e=f$, so the two ranges
agree.

For an open $V\subseteq Y$, write $f^{-1}V=e^{-1}O$ for an open $O$
of the product. Then $g^{-1}V$ is the saturation of $O$ under the
projection onto $K\times 2^F$. Indeed, if $z$ agrees with $w\in O$
on those coordinates, choose a basic neighbourhood of $w$ inside $O$.
We can also match the finitely many extra bits of this neighbourhood,
so a valid choice of $a(z)$ lands in $f^{-1}V$. The reverse inclusion
follows directly from the definition. The saturation is open, since the
projection is open and continuous. $\blacksquare$
