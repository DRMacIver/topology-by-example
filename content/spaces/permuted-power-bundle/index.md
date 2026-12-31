---
name: Permuted power bundle over the triangle fibre product manifold
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.TriangleGroups.PermutedPower.nonempty}
lean:
  type: TopologyByExample.TriangleGroups.PermutedPower.Space
  module: TopologyByExample.Spaces.PermutedPower.Properties
forms:
  subject: the permuted power bundle over the triangle fibre product manifold
---
## Definition

Let $M$ be the
[triangle fibre product four-manifold](../triangle-fibre-product-manifold/index.md)
and write $q\colon U\to M$ for its
[universal covering](../triangle-fibre-product-manifold/results/covering.md).
Its covering group $\Gamma$ consists of pairs of elements of the two
even triangle groups with equal permutation labels. Write
$\rho\colon\Gamma\to A_{17}$ for the common label and
$L=\{0,\ldots,16\}$ for the letters.

Let $\Gamma$ act on $M^L$ by permuting factors,
$$
(g\cdot y)_i=y_{\rho(g)^{-1}i}.
$$
The **permuted power bundle over the triangle fibre product manifold**
is the space
$$
E=(U\times M^L)/\Gamma
$$
with the quotient topology for the diagonal action
$g(u,y)=(gu,g\cdot y)$. The projection $p\colon E\to M$ sends
$[u,y]$ to $q(u)$. For $m\in M$ the constant tuple $(m)_{i\in L}$
gives a section $s_m$ sending $q(u)$ to $[u,(m)_{i\in L}]$.
Permuting a constant tuple leaves it unchanged, so the section
is well defined and continuous by the quotient topology.

## Description

This [compact](compact.md), [path connected](path-connected.md)
[manifold](topological-manifold.md) has a
[universal covering by $\mathbb R^{72}$](results/covering.md).
Its [first integral homology vanishes](trivial-first-homology.md),
while [fifth homology contains an element of order two](results/fifth-homology.md).

The [Lefschetz numbers of its self-maps](results/lefschetz-numbers.md)
are exactly $1$, $\chi(M)$ and $\chi(M)^{18}$. All are positive, so
[every continuous self-map has a fixed point](fixed-point-property.md).
