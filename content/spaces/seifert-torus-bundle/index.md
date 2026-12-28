---
name: Six-torus bundle over the eighty-vertex order complex
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.SeifertTorus.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.SeifertTorus.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SeifertTorus.nontrivial}
lean:
  type: TopologyByExample.SeifertTorus.Space
  module: TopologyByExample.Spaces.SeifertTorus.Bundle
forms:
  subject: the six-torus bundle over the eighty-vertex order complex
---
## Definition

Let $M$ be the [eighty-vertex order complex](../eighty-vertex-order-complex/index.md)
and $U$ its universal cover. Identify the group $\Gamma$ of covering
transformations, acting on the left, with the group in the
[presentation of the fundamental group](../eighty-vertex-order-complex/finite-fundamental-group.md)
$$
\Gamma=\langle a,b\mid aba=bab,\ (ab)^3=a^7\rangle.
$$
Here a covering transformation is a homeomorphism of $U$ commuting
with the projection to $M$. In the path model one can pass from
right to left actions by inverting the loops.

Index seven coordinates by $0,\ldots,6$. Let $\alpha(i)=i+1$ modulo
seven and take the values of $\beta$ in order to be $5,0,6,4,2,3,1$.
Direct composition gives $\alpha\beta\alpha=\beta\alpha\beta$ and
$(\alpha\beta)^3=\alpha^7=1$. Thus $a\mapsto\alpha$, $b\mapsto\beta$
define an action $\rho$ of $\Gamma$ by permutations. A permutation
$\sigma$ acts on vectors by $(\sigma v)_{\sigma i}=v_i$.

Put
$$
V=\left\{v\in\mathbb R^7:\sum_i v_i=0\right\},
\qquad L=V\cap\mathbb Z^7.
$$
The **six-torus bundle over the eighty-vertex order complex** is the
quotient $X$ of $U\times V$ by the transformations
$$
(u,v)\longmapsto(gu,\ell+\rho(g)v)
\qquad(g\in\Gamma,\ \ell\in L),
$$
with the quotient topology. Write $q$ for this quotient map.

## Description

The [projection to $M$](results/torus-bundle.md) has fibre
$(\mathbb R/\mathbb Z)^6$. The total space is a
[compact](compact.md), [path connected](path-connected.md)
[CW-complex](cw-complex.md) with
[nine-dimensional Euclidean charts](locally-n-euclidean.md).
It is [homogeneous](homogeneous.md) and [aspherical](aspherical.md).
Its [first integral homology vanishes](trivial-first-homology.md),
but its [second integral homology contains an element of order two](results/second-homology.md).
A [translation along the fibres](homeomorphism-fixed-point-property.md)
moves every point.
