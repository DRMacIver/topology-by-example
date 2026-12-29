---
name: Cyclic third homology and simplicity of the complexified Lie algebra
kind: general
status: lean
lean: TopologyByExample.MaltsevCompact.Lie.Model.simple_of_cyclic
concerns:
  properties: [compact, connected, admits-topological-group-structure]
---
## Statement

Let $G$ be a group with a [compact](../properties/compact.md)
[connected](../properties/connected.md) topology and an injective continuous
homomorphism $\rho:G\to U(n)$ into a finite-dimensional unitary group.
Suppose that every continuous homomorphism $G\to\mathbb C^\times$ is
trivial, $H_3(G;\mathbb Z)$ is cyclic, and the real Lie algebra
$\mathfrak g$ of $\rho(G)$ has positive dimension. Then
$L=\mathfrak g+i\mathfrak g$ is simple, meaning that it is nonabelian
and has no nonzero proper complex ideal.

## Proof

Identify $G$ with its image by compactness. The complexification has
[zero centre](compact-matrix-group-trivial-characters.md), so positive
dimension makes it nonabelian. Suppose it has a nonzero proper ideal $I$.
Let $J$ be its orthogonal complement in $L$ for the Hermitian inner
product $\langle X,Y\rangle=\operatorname{tr}(X^*Y)$. The adjoint of
$Y\mapsto[X,Y]$ is $Y\mapsto[X^*,Y]$, which preserves $I$ for $X\in L$.
Thus $J$ is a nonzero ideal too. The bracket $[I,J]$ is contained in
$I\cap J=0$.

Apply [detection by third homology](compact-matrix-group-ideal-third-homology.md)
to both ideals. Each gives a map from the three-sphere $\mathrm{SU}(2)$
to $G$. Let $x,y\in H_3(G;\mathbb Z)$ be the images of the fundamental
class for $I,J$, respectively. Conjugation on $I$ sends $x$ to an element
of infinite order and $y$ to zero, since the map for $J$ commutes with
$I$. Conjugation on $J$ sends $y$ to an element of infinite order.
A relation $mx+ny=0$ therefore forces $m=n=0$, contradicting cyclicity.
$\blacksquare$
