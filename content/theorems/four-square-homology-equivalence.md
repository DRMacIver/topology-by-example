---
name: Fixed points via the homology of the four-square complex
kind: general
concerns: {properties: [fixed-point-property, compact, cw-complex], spaces: [four-square-complex]}
status: lean
lean: TopologyByExample.CWFrame.fixed_of_positive
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[CW complex](../properties/cw-complex.md). Suppose there is a
continuous map $p:X\to Y$ to the
[four-square complex](../spaces/four-square-complex/index.md)
inducing isomorphisms on integral and rational homology in every
degree. Then $X$ has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

By the [homology of $Y$](../spaces/four-square-complex/torsion-free-homology.md),
$X$ is path connected and its positive homology is free of ranks three
and four in degrees two and four, zero elsewhere. For a continuous
$f:X\to X$ write $F,G$ for the induced rational endomorphisms in
these degrees. Its Lefschetz number is
$1+\operatorname{tr}F+\operatorname{tr}G$.

Lift the four axis classes $v_i$ and product classes $w_i$ of
[the fixed-point calculation for $Y$](../spaces/four-square-complex/fixed-point-property.md)
through $p_*$, keeping the same notation for the lifts.
Naturality of change of coefficients gives the same integral lattice
with basis $v_0,v_1,v_3$ and $v_2=-v_0-v_1-2v_3$. In particular $F$
has integer coefficients in this basis.

Every linear functional $a$ on $H_2(X;\mathbb Q)$ comes by pullback
from $Y$. By the [product evaluation](cup-square-product.md) on $Y$
and [naturality](cup-powers-natural.md) along $p$,
$$
a^2(w_i)=2a(v_i)^2 .
$$
Apply the same identity to $a\circ F$ and use naturality along $f$.
This gives $a^2(Gw_i)=2a(Fv_i)^2$ for the same degree-four
functional. Thus the two identities in the
[four-square trace argument](../spaces/four-square-complex/fixed-point-property.md)
hold on $X$. That argument uses only these identities, the ranks,
the relation and integrality to force
$1+\operatorname{tr}F+\operatorname{tr}G\ne0$.
The Lefschetz fixed-point theorem now gives a fixed point.
$\blacksquare$
