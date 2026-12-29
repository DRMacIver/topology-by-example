---
name: Triple triangle six-manifold
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.TriangleGroups.Trifold.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.TriangleGroups.Trifold.nontrivial}
lean:
  type: TopologyByExample.TriangleGroups.Trifold.Space
  module: TopologyByExample.Spaces.Trifold.Witness
forms:
  subject: the triple triangle six-manifold
---
## Definition

Take the [triangle planes](../triangle-fibre-product-manifold/index.md)
$P,P'$ with vertex orders $(2,17,55)$ and $(3,7,13)$ respectively.
Write $D,D'$ for the even triangle groups, $\lambda\colon D\to A_{17}$
for the first permutation label, and $x,y$ for the first two rotations
of $D'$, of orders three and seven.

Use two labels on $D'$. One is the
[label extending to reflections](../reflected-power-bundle/results/labels.md)
$\sigma$. The [other label](results/labels.md) $\mu$ is given by
$$
\begin{aligned}
A=\mu(x)&=(0\,5\,4)(1\,6\,2)(8\,16\,12)(10\,15\,11),\\
C=\mu(y)&=(0\,4\,8\,3\,7\,6\,1)(9\,13\,12\,16\,15\,10\,14).
\end{aligned}
$$
Permutations act on $0,\ldots,16$ and compose from right to left.

Put
$$
T=\{(a,b,c)\in D\times D'\times D':
        \lambda(a)=\sigma(b),\quad \mu(b)=\mu(c)\}.
$$
The **triple triangle six-manifold** is the quotient
$$
E=(P\times P'\times P')/T
$$
for the coordinatewise action.

## Description

Projection onto the first two factors gives a
[retraction](results/retraction.md) onto a four-manifold with a
fixed-point-free symmetry. It follows that $E$ has a
[continuous self-map without fixed points](fixed-point-property.md).
Every homeomorphism of $E$ is
[homotopic to the identity](results/homeomorphisms.md) and
[fixes a point](homeomorphism-fixed-point-property.md).

This [compact](compact.md) [manifold](topological-manifold.md)
has [universal cover $\mathbb R^6$](results/covering.md).
Its [integral homology is torsion-free](torsion-free-homology.md),
its [first homology vanishes](trivial-first-homology.md) and
its [Euler characteristic is negative](results/euler.md).
