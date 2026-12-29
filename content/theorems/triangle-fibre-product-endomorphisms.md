---
name: All nontrivial endomorphisms of a triangle fibre product are inner
kind: general
status: lean
lean: TopologyByExample.TriangleGroups.Letters.trivial_or_inner
---
## Statement

Let $\Gamma=D_1\times_{A_{17}}D_2$ be the
[perfect fibre product](triangle-fibre-product-perfect.md) defined
by the pairs $(a,b)$ and $(c,d)$ of permutations.
Every endomorphism of $\Gamma$ is trivial or conjugation by an
element of $\Gamma$.

## Proof

**Separating the factors.** Let $F$ be an endomorphism and
$h\colon\Gamma\to D_i$ one of its components. Its image is perfect.
The two projection kernels in $\Gamma$ are normal and commute with
each other. The same holds for their images in $h(\Gamma)$, so
[one image must be trivial](triangle-group-commuting.md).
Both projections are onto. Thus $h$ factors through one projection.

Every homomorphism $D_1\to D_2$ or $D_2\to D_1$ is trivial.
The order of the image of a rotation divides its source order
and, by the [finite order theorem](triangle-group-torsion.md),
one of the three target orders. These are coprime across the
two triples. Consequently
$$
F(x,y)=(p(x),q(y))
$$
for endomorphisms $p$ of $D_1$ and $q$ of $D_2$.

**The permutation tests.** Write $f,g$ for the two quotient
maps to $A_{17}$. Considering pairs $(x,1)$ or $(1,y)$ shows
that $p$ preserves $\ker f$ and $q$ preserves $\ker g$.
These conditions persist after conjugating either output.
By [alignment](triangle-group-alignment.md), in each nontrivial
component we can therefore test the choices $r_0\mapsto r_0^{\pm1}$
and $r_1\mapsto r_1^{\pm1}$ on the corresponding pair of permutations.
Every word equal to the identity on the original pair must still
be equal to the identity after substitution.

For the first pair $a=a^{-1}$ and
$$
(ababbab^{-1})^{39}=1.
$$
Replacing $b$ by $b^{-1}$ makes the displayed permutation move
$0$. In the second pair $(cd)^{13}=1$, whereas neither
$(c^{-1}d)^{13}$ nor $(cd^{-1})^{13}$ is the identity. Inverting
both breaks the relation
$$
(cdc^{-1}dd)^{15}=1.
$$
These tests follow by applying the permutations to the seventeen
letters. Only the original images of both generators remain in
either group. Undoing the conjugations proves that each component
is trivial or inner.

**A common conjugator.** If precisely one component were trivial,
the other, being onto, could not have its image entirely in the
kernel of the corresponding quotient map. If both are inner, say
by $u,v$, then conjugation by $f(u)$ and by $g(v)$ agree on all
of $A_{17}$. The centre of $A_{17}$ is trivial, since a central
permutation preserves the support of every three-cycle. Hence
$f(u)=g(v)$ and $(u,v)\in\Gamma$ is the required conjugator.
$\blacksquare$
