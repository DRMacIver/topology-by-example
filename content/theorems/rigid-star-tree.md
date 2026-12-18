---
name: Trees of rigid hyperconnected stars
kind: general
concerns:
  properties: [rigid, hyperconnected, t1, uniquely-homogeneous]
status: lean
lean: TopologyByExample.RigidStarTree.unique
---
## Statement

Let $B$ be a nontrivial [rigid](../properties/rigid.md)
[hyperconnected](../properties/hyperconnected.md) [$T_1$](../properties/t1.md)
space with a chosen point $o$. Take the free group $G$ on generators
$a_b$ indexed by $b\in B\setminus\{o\}$. At each $g\in G$ form a star
$$
s_g(o)=g,\qquad s_g(b)=ga_b \quad (b\ne o).
$$
A set $U\subseteq G$ is open if $s_g^{-1}(U)$ is open in $B$ for
every $g$. Then $G$ is [uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

For $j\in G$ define $D_j(z)=b$ if the reduced word for $j^{-1}z$
begins with $a_b$, and $D_j(z)=o$ if it is empty or begins with an
inverse. Then $D_js_j$ is the identity, while $D_js_g$ is constant
when $g\ne j$. Indeed, appending a generator to a nonempty reduced
word leaves the first letter unchanged unless the whole word cancels,
in which case both readings are $o$. Thus $D_j$ is continuous and
$s_j$ is an embedding.

As in the [coordinate argument for countable stars](block-tree-translations.md),
the coordinates separate vertices. For $j\ne k$ every $z$ satisfies
$$
D_j(z)=D_j(k)\quad\text{or}\quad D_k(z)=D_k(j).
$$
Indeed, this holds at $j$ and is preserved by each generator step
in either direction.

Let $h$ be a homeomorphism. On the image under $h$ of the star at $g$
choose a nonconstant coordinate $D_j$. For every $k\ne j$ the second
equality above must hold throughout that image. Otherwise failure of
each equality defines a nonempty relatively open set, since $B$ is
$T_1$. These sets are disjoint, contradicting hyperconnectedness.
So every point $z$ in the image agrees with $s_j(D_j(z))$ in every
coordinate and hence lies in the star at $j$.

Applying this argument to $h^{-1}$ shows that $h$ maps the star at $g$
onto the star at $j$, since a star cannot lie in any other star.
Rigidity gives $h s_g=s_j$. Reading the centre shows $j=h(g)$,
and reading the remaining points gives $h(ga_b)=h(g)a_b$.
Thus $h$ is left translation by $h(1)$. Conversely all left translations
are homeomorphisms, since they carry stars to stars respecting their
labels. These translations act simply transitively. $\blacksquare$
