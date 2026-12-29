---
name: Permuted power bundle over a reflected triangle pair
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.TriangleGroups.Reflected.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.TriangleGroups.Reflected.nontrivial}
lean:
  type: TopologyByExample.TriangleGroups.Reflected.Space
  module: TopologyByExample.Spaces.ReflectedPower.Witness
forms:
  subject: the permuted power bundle over a reflected triangle pair
---
## Definition

Use the [triangle fibre product four-manifold](../triangle-fibre-product-manifold/index.md)
$M=U/\Gamma$, where $U=P\times P'$ is a product of hyperbolic planes.
Keep its notation for the even triangle groups $D,D'$ and their
permutation labels $\lambda,\lambda'$ in $A_{17}$, acting on
$L=\{0,\ldots,16\}$. Write $x=r'_0$ and $y=r'_1$ for the rotations
of orders three and seven in $D'$.

Give $D'$ a [second label](results/labels.md) $\sigma$ in $A_{17}$,
composing permutations from right to left, by
$$
\begin{aligned}
X=\sigma(x)&=(0\,8\,16)(3\,4\,12)(5\,9\,13)(6\,10\,14)(7\,11\,15),\\
Y=\sigma(y)&=(0\,16\,11\,2\,14\,9\,8)(1\,13\,12\,4\,3\,15\,10).
\end{aligned}
$$
This label extends to the reflections in the sides of the triangle.
Form the [base](results/base.md)
$$
B=U/\Pi,\qquad
\Pi=\{(a,b)\in D\times D':\lambda(a)=\sigma(b)\}.
$$
Let $\Pi$ act on $M^L$ using the original label
$\rho(a,b)=\lambda'(b)$, so that
$(g\cdot z)_i=z_{\rho(g)^{-1}i}$.

The **permuted power bundle over a reflected triangle pair** is
$$
E=(U\times M^L)/\Pi,
$$
with the quotient topology for the diagonal action.

## Description

A [fixed-point-free symmetry of the base](results/motion.md) leads to a
[continuous self-map of $E$ without fixed points](fixed-point-property.md).
Every homeomorphism of $E$ is
[homotopic to the identity](results/homeomorphisms.md) and
[fixes a point](homeomorphism-fixed-point-property.md).

This [compact](compact.md) [manifold](topological-manifold.md)
has [universal cover $\mathbb R^{72}$](results/covering.md).
Its [first homology vanishes](trivial-first-homology.md), and
its [fifth integral homology contains an element of order three](results/fifth-homology.md).
