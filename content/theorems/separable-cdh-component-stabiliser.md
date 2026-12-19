---
name: A component criterion for the orbits of a point stabiliser
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, has-cut-point, strongly-2-homogeneous]
status: lean
lean: TopologyByExample.HomogeneousCut.stabilizer_of_component
---
## Statement

Let $C$ be the component of $p$ in a separable
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space $X$. Suppose that if $C$ has a cut point then it is strongly
$2$-homogeneous. For $x,y\ne p$ there is a homeomorphism of $X$
fixing $p$ and taking $x$ to $y$ if and only if some homeomorphism
takes $x$ to $y$ and $(x\in C\iff y\in C)$.

## Proof

Every homeomorphism fixing $p$
[preserves](homeomorphisms-preserve-components.md) its component.
Conversely use the [internal motion](separable-cdh-move-inside.md)
if $x,y\in C$ and the [external motion](separable-cdh-move-outside.md)
otherwise. $\blacksquare$
