---
name: Range-preserving extension over a Boolean product
kind: general
concerns: {properties: [t2, second-countable, compact]}
status: lean
lean: TopologyByExample.StarUltrafilters.Full.extend
---
## Statement

Let $e:X\to K\times 2^J$ induce the topology on $X$. Assume that
$e(X)$ maps onto $K\times 2^F$ for every $F\subseteq J$ of size at
most $\kappa$, where $\kappa$ is infinite and $|K|\le\kappa$.

For every continuous $f:X\to Y$ into a Hausdorff space of weight at
most $\kappa$ there is a continuous $g:K\times 2^J\to Y$ with
$g\circ e=f$ and $g(K\times 2^J)=f(X)$.

## Proof

Every nonempty basic open set meets $e(X)$, since only finitely
many bits need to be specified. Choose
[determining coordinates](boolean-product-dependence.md) $F$ for $f$.
For each $z$ choose $a(z)\in X$ with $e(a(z))$ agreeing with $z$ on
the first coordinate and $F$. Set $g(z)=f(a(z))$. The choice does
not affect this value, and the two ranges agree.

For an open $V\subseteq Y$, write $f^{-1}V=e^{-1}O$ for an open $O$
of the product. Then $g^{-1}V$ is the saturation of $O$ under the
projection onto $K\times 2^F$. Indeed, if $z$ agrees with $w\in O$
on those coordinates, choose a basic neighbourhood of $w$ inside $O$.
We can also match the finitely many extra bits of this neighbourhood,
so a valid choice of $a(z)$ lands in $f^{-1}V$. The reverse inclusion
follows directly from the definition. Such a saturation is open. $\blacksquare$
