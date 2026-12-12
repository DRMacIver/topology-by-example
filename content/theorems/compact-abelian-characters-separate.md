---
name: Continuous characters separate the points of compact Hausdorff abelian groups
kind: general
status: lean
lean: TopologyByExample.OpenProblems.Solutions.CompactAbelian.charsSeparate_of_compact
concerns:
  properties: [compact, t2, admits-topological-group-structure]
---
## Statement

A *continuous character* of a topological group is a continuous homomorphism
into the multiplicative group of complex numbers of modulus one. If $G$ is
a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
abelian topological group and $g\ne 1$ in $G$, there is a continuous
character $\chi$ of $G$ with $\chi(g)\ne 1$.

## Proof

We use translations on a Hilbert space to find a continuous function that
each translation multiplies by a scalar. The scalars give the character.

*An operator detecting translation by $g$.* Equip $G$ with its Haar
probability measure $\mu$, a translation-invariant regular Borel measure.
Every nonempty open set has positive measure since finitely many translates
cover $G$. Work in the complex Hilbert space $L^2(G,\mu)$ of square-integrable
functions modulo equality almost everywhere. Translation
$L_a v(x)=v(ax)$ is unitary by invariance of $\mu$.

Take disjoint open neighbourhoods of $1$ and $g$. Intersecting the first
with the inverse image of the second under translation by $g$ gives an
open neighbourhood $U$ of $1$ disjoint from $gU$. By
[normality](compact-t2-implies-normal.md) and [Urysohn's lemma](urysohns-lemma.md)
choose a continuous real function $k$ equal to $1$ at $1$ and zero off $U$.
Define
$$
Tv(x)=\int_G k(xy^{-1})v(y)\,d\mu(y).
$$
The kernel varies continuously in $x$ uniformly over $y$ by compactness.
Thus $Tv$ is continuous, and the image of the unit ball is uniformly
bounded and equicontinuous since $\int_G |v|\,d\mu\le\|v\|_2$.
By the Arzelà–Ascoli theorem this image has compact closure in the uniform
norm, hence also in $L^2$. Thus $T$ is compact. Substitution of $ay$ for
$y$ and commutativity give $TL_a=L_aT$. Since $L_a^*=L_{a^{-1}}$, the
adjoint $T^*$ also commutes with translations.

For $v(y)=k(y^{-1})$ we have $Tv(1)>0$ and $Tv(g)=0$, by the choice of
$U$. Hence $T(L_gv-v)$ is a continuous function nonzero at $1$ and is
nonzero in $L^2$. Put $S=T^*T$. Since $\langle w,Sw\rangle=\|Tw\|_2^2$,
we have $L_gSv-Sv=S(L_gv-v)\ne 0$.

*A common eigenvector.* By the spectral theorem for compact self-adjoint
operators, the closed span of the eigenspaces of $S$ for nonzero
eigenvalues contains the range of $S$, and each such eigenspace is
finite-dimensional. Thus on some such eigenspace $L_g$ is not the identity.
The translations preserve that space and form a commuting family of
unitaries there. They have a common orthonormal eigenbasis, obtained by
splitting into eigenspaces of any nonscalar member and repeating on each
smaller invariant space. Choose a basis vector $w$ with
$L_aw=\chi(a)w$ for all $a$ and $\chi(g)\ne 1$.

The scalars have modulus one and multiply according to the group law.
Since $Sw\ne 0$, the continuous function $\psi=Tw$ is nonzero. The
identity $\psi(ax)=\chi(a)\psi(x)$ holds everywhere since both sides are
continuous in $x$ and agree almost everywhere. Fixing $x$ with
$\psi(x)\ne 0$ gives $\chi(a)=\psi(ax)/\psi(x)$, proving continuity.
$\blacksquare$
