---
name: The underlying space of a first countable group with a closed normal subgroup of countable index
kind: general
concerns:
  properties: [admits-topological-group-structure, first-countable, countable, zero-dimensional]
status: lean
lean: TopologyByExample.DispersionCosets.product
---
## Statement

Let $H$ be a closed normal subgroup of countable index in a
[first countable](../properties/first-countable.md)
[topological group](../properties/admits-topological-group-structure.md)
$G$. With the quotient topology on $G/H$ there is a homeomorphism
$$G\cong H\times G/H.$$

## Proof

Write $q:G\to G/H$ for the projection. It is open because
$q^{-1}(q(U))$ is the union of the translates $Uh$ for $h\in H$.
Thus $G/H$ is a topological group, since the multiplication and
inversion descend along open surjections. Its singletons are closed
since their preimages are cosets of $H$. Being a
[completely regular](admits-group-implies-completely-regular.md)
countable space, it is [zero-dimensional](countable-completely-regular-implies-zero-dimensional.md).

Choose a [continuous section](countable-open-surjection-section.md)
$s:G/H\to G$. The maps
$$x\longmapsto (s(q(x))^{-1}x,q(x)),\qquad
(h,c)\longmapsto s(c)h$$
are continuous. The first coordinate of the first map lies in $H$
because its image under $q$ is the identity. The equation $q(s(c))=c$
shows that the two maps are inverse. $\blacksquare$
