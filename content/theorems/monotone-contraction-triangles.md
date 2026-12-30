---
name: 'Separating points by triangles along a contraction'
kind: general
concerns:
  properties: [monotonically-normal, hereditarily-lindelof, countable-chain-condition, connected, separable, separable-compression]
status: lean
lean: TopologyByExample.MonotoneContraction.separating_of_paths
---
## Statement

Let $Y$ be [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
and satisfy the
[countable chain condition](../properties/countable-chain-condition.md).
Let $X$ be [monotonically normal](../properties/monotonically-normal.md)
and $I$ be [connected](../properties/connected.md) and
[separable](../properties/separable.md). Suppose
$H:I\times Y\to X$ is separately continuous, with $H_a$ injective and
$H_b$ constant, where $H_t(x)=H(t,x)$. Then countably many continuous
real-valued functions separate the points of $Y$.

## Proof

Fix a countable dense set $T\subseteq I$ containing $a$, and a monotone
normality operator $m$ on $X$. By
[countable approximation](monotone-contraction-separable-images.md)
there is a countable $D\subseteq X$ whose closure contains the image
of $H$. We will choose countably many continuous $g:X\to\mathbb R$
and use all $g\circ H_t$ for $t\in T$.

**Detecting equalities.** For each $s,t\in T$, the open set
$$
\{z:H_s(z)\ne H_t(z)\}
$$
is covered by the open sets
$\{z:g(H_s(z))\ne g(H_t(z))\}$ as $g$ varies. This follows from
normality and the Hausdorff property of $X$. The set being covered is
Lindelöf, so choose the functions of a countable subcover. Any two
points $x,y$ agreeing on these compositions satisfy
$$
H_s(x)=H_t(x)\quad\Longleftrightarrow\quad H_s(y)=H_t(y)
\qquad(s,t\in T).
$$

**A countable family for triangles.** Call a pair of distinct points
$r,s$ in an open set $U$ an edge in $U$ if $s\in m(r,U)$. For an
edge whose endpoints lie in $\overline D$, choose $u,v\in D$ that
[test](monotone-contraction-pair-tests.md) $r,s$ and satisfy
$$
u\in m(r,U),\qquad v\in m(s,U).
$$
Indeed, take disjoint open neighbourhoods $P,Q$ of $r,s$ and choose
$u$ also in $m(r,P)$ and $v$ also in $m(s,m(s,Q))$. These
intersections are open neighbourhoods of the endpoints.

A triangle in $U$ consists of three points $r,s,t$ whose ordered
pairs $(r,s),(r,t),(s,t)$ are edges in $U$. Consider two triangles
with vertices in $\overline D$, one in $U$ and one in $V$, with
$\overline U\cap\overline V=\varnothing$. Record the six ordered
pairs $u,v$ just chosen, one per edge in a fixed order. Only
countably many records are possible. For each realised record choose
one representative pair of triangles, in sets $U',V'$. Choose a
continuous $g:X\to\mathbb R$ equal to $0$ on $\overline{U'}$
and $1$ on $\overline{V'}$.

For *every* pair of triangles with that record, each edge of the first
triangle has an endpoint where $g=0$. Indeed, its tests coincide
with those of the corresponding representative edge, so the
[pair of tests lemma](monotone-contraction-pair-tests.md) puts one
endpoint in $U'$. Likewise each edge of the second triangle has
an endpoint where $g=1$.

**Finding the two triangles.** Suppose distinct $x,y$ agree on all
our compositions. Take open neighbourhoods $U,V$ of $H_a(x),H_a(y)$
with disjoint closures. The map
$$
\gamma(t)=(H_t(x),H_t(y))
$$
is continuous and nonconstant, since the components differ at $a$
and coincide at $b$. Around any value $\gamma(c)$, every open
neighbourhood contains a different value $\gamma(d)$ with $d\in T$.
Indeed, an isolated point of the connected image would make it a
singleton, and density of $T$ then supplies $d$ by continuity.

First choose $s\in T$ with $\gamma(s)\ne\gamma(a)$ inside
$$
\bigl(U\cap m(H_a(x),U)\bigr)\times
\bigl(V\cap m(H_a(y),V)\bigr).
$$
Next intersect this neighbourhood with
$m(H_s(x),U)\times m(H_s(y),V)$ and remove $\gamma(a)$. It is still
an open neighbourhood of $\gamma(s)$, so choose $t\in T$ with
$\gamma(t)$ in it and distinct from $\gamma(s)$. By the equality
test, the three positions are pairwise distinct in each component.
Thus the times $a,s,t$ give triangles in $U,V$.

For the function $g$ chosen for their record, the values of
$g\circ H_c$ at $x,y$ agree for each $c=a,s,t$. Each pair among
the three shared values must include both $0$ and $1$, by the
endpoint property of the two triangles. This is impossible.
$\blacksquare$
