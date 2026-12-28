---
name: Extension of degree-zero maps over a ball
kind: general
concerns: {properties: [cw-complex, fixed-point-property]}
status: lean
lean: TopologyByExample.CWComplexes.piSphere_extension_iff_degree_zero
---
## Statement

Let $n\ge 1$ and give $\mathbb R^{n+1}$ the maximum norm.
Write $B$ for its closed unit ball and $S$ for its unit sphere.
A continuous map $u\colon S\to S$ extends to a continuous map
$B\to S$ if and only if it induces the zero map on
[singular homology](../glossary/singular-homology.md) $H_n(S;\mathbb Q)$.

## Proof

*An extension gives zero on homology.* The induced homomorphism factors
through $H_n(B;\mathbb Q)=0$, since $B$ is contractible and $n>0$.

*Zero on homology gives an extension.* Radial rescaling identifies $S$
with the usual $n$-sphere. Its top integral homology is
[infinite cyclic](sphere-product-homology.md), taking the other factor
to be a point. If an integral cycle bounds a rational chain, clearing
denominators shows that some positive multiple bounds an integral chain.
Thus the coefficient map to rational homology is injective. Consequently
$u$ also induces zero in integral degree $n$.

Take a basepoint $s\in S$ and use $u(s)$ as basepoint in the target.
For $n\ge 2$, the sphere is $(n-1)$-connected by cellular approximation
using its decomposition into a point and an $n$-cell. The Hurewicz
theorem then identifies $\pi_n(S,u(s))$ with $H_n(S;\mathbb Z)$.
For $n=1$ the [degree-one Hurewicz map](degree-one-hurewicz.md) is
also an isomorphism since the fundamental group of the circle is
abelian. Under this map the class of $u$ goes to the image of a
fundamental class. Hence $u$ is [homotopic to a constant](../glossary/homotopy-and-retract.md).

Choose a homotopy $H$ from $u$ to a constant $q$. For $0<r\le 1$
and $v\in S$, put $F(rv)=H(v,1-r)$ and set $F(0)=q$.
This is continuous since the surjection $(v,r)\mapsto rv$ from
$S\times[0,1]$ to $B$ is a quotient map. Its restriction to $S$ is $u$.
$\blacksquare$
