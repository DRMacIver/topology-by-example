---
name: Splitting a cross product by a linear functional
kind: general
concerns: {properties: [torsion-free-homology, trivial-first-homology]}
status: lean
lean: TopologyByExample.Kunneth.cross_split
---
## Statement

Let $X$ be any space and let $Y$ have projective
[integral homology](../glossary/singular-homology.md) in every degree.
Suppose that $y\in H_j(Y)$ admits a homomorphism
$\ell\colon H_j(Y)\to\mathbb Z$ with $\ell(y)=1$.
Then for every $i$ there is a homomorphism
$$
r\colon H_{i+j}(X\times Y)\to H_i(X)
\quad\text{with}\quad r(x\times y)=x
$$
for the [singular cross product](integral-cross-product.md).

## Proof

Split the chains of $Y$ as in the [Künneth basis proof](integral-kunneth-basis.md).
At each stage the quotient map from cycles onto homology has
a section by projectivity. This makes the boundaries a direct
summand of the cycles. Starting with the free group of zero-chains,
the cycles are projective by induction, since a section of the
boundary map onto its image splits off the next group of cycles.

Project chains of degree $j$ onto homology along this splitting
and apply $\ell$. Extend the resulting functional $p$ by zero
in every other degree. It vanishes on boundaries. Consequently
$$
L(a\otimes b)=p(b)a
$$
commutes with the differential on the tensor complex, since the
term containing $p(\partial b)$ vanishes.

Apply the reverse chain map from the
[comparison with the product](integral-kunneth-basis.md) and then
$L$. That comparison works for arbitrary spaces, since the
fillings it uses are in the models consisting of simplices.
The composite takes cycles of degree $i+j$ to cycles of degree
$i$ and boundaries to boundaries. On a cross product of cycles
the reverse chain map recovers their tensor up to a boundary.
Hence the induced map sends $x\times y$ to $\ell(y)x=x$. $\blacksquare$
