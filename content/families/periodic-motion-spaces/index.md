---
name: Spaces of periodic motions
parameters: 'four independent choices: affine or projective motions, a countable or an uncountable basis, a Hausdorff or a hyperconnected topology, and with or without an infinite compact test set'
conditions:
  - id: affine
    statement: 'the motions are affine'
    lean: '(P.line = false)'
  - id: projective
    statement: 'the motions are projective'
    lean: '(P.line = true)'
  - id: countable-basis
    statement: 'the basis is countable'
    lean: '(P.wide = false)'
  - id: uncountable-basis
    statement: 'the basis is uncountable'
    lean: '(P.wide = true)'
  - id: hausdorff
    statement: 'the topology is Hausdorff'
    lean: '(P.hausdorff = true)'
  - id: hyperconnected
    statement: 'the topology is hyperconnected'
    lean: '(P.hausdorff = false)'
  - id: test-set
    statement: 'there is a compact test set'
    lean: '(P.tested = true)'
  - id: no-test-set
    statement: 'there is no test set'
    lean: '(P.tested = false)'
lean:
  binders: '(P : TopologyByExample.PeriodicMotion.Plan)'
  space: TopologyByExample.PeriodicMotion.Space P
  module: TopologyByExample.Spaces.PeriodicMotion.Space
forms:
  subject: 'a space of periodic motions'
---
## Definition

Let $K$ be the algebraic closure of the field with three elements. It is
countably infinite, and every finite subset of $K$ generates a finite subfield.

**The vector space.** The index set $I$ is $\mathbb N$ or
$\mathbb N\times\mathbb R$. The *level* of an index is $n$ for $n\in\mathbb N$
and for $(n,a)\in\mathbb N\times\mathbb R$. Let $V$ be the vector space over $K$
with basis $(e_i)_{i\in I}$, and write $x_i$ for the coordinates of $x\in V$, all
but finitely many of which are zero. The *test axes* are the basis vectors
$e_n$ in the first case and $e_{(n,0)}$ in the second. In both cases they are
written $t_n$, for $n\in\mathbb N$.

**Observations.** These are linear functionals $\mu_m$ on $V$, for
$m\in\mathbb N$. If $I=\mathbb N$, then $\mu_m(x)=x_m$. If
$I=\mathbb N\times\mathbb R$, take a countable base of $\mathbb N\times\mathbb R$,
where $\mathbb N$ is discrete, and fix a surjection $k\mapsto(l_k,W_k,r_k)$ from $\mathbb N$ onto the
triples of a level, a member of the base and a natural number. Put
$$
\mu_{2k}(x)=x_{(2k,0)},\qquad
\mu_{2k+1}(x)=x_{(2k+1,0)}+\sum_{a\ne 0,\ (l_k,a)\in W_k}x_{(l_k,a)}.
$$
Every pair of a level and a member of the base occurs for infinitely many $k$. In both
cases $\mu_m(t_n)$ is $1$ if $m=n$ and $0$ otherwise.

**Motions.** Write an affine bijection of $V$ as $g(x)=Lx+g(0)$ with $L$ linear,
and call $d_g(x)=Lx-x$ the *displacement* of $x$. Let $\widehat G$ consist of
the affine bijections $g$ for which

* the set $\{d_g(e_i):i\in I\}$ is finite, and
* if $I=\mathbb N$, then $d_g(e_{2n})=0$ for all sufficiently large $n$. If
  $I=\mathbb N\times\mathbb R$, then $d_g(e_i)=0$ for all indices $i$ of
  sufficiently high level.

This is a group. If $L$ and $M$ are the linear parts of two of its members, then
$LMe_i-e_i=L(Me_i-e_i)+(Le_i-e_i)$ and
$L^{-1}e_i-e_i=-L^{-1}(Le_i-e_i)$, and both conditions pass to products and
inverses. If $I=\mathbb N$, put $G=\widehat G$. If $I=\mathbb N\times\mathbb R$,
let $G$ be the subgroup of those $g\in\widehat G$ whose linear part fixes every
vector in the common kernel of some finite set of observations. It is a subgroup, since
a product fixes the common kernel of the union of two such finite sets, and an inverse fixes the
same vectors as the map itself.

In the *affine* case let $X=V$ and $\Gamma=G$. In the *projective* case let $X$
be the set of lines through $0$ in $V$, and let $\Gamma$ be the group of linear
maps in $G$, acting on $X$. Write $[x]$ for the line of a nonzero vector $x$.
The elements of $\Gamma$ are called the *motions* of $X$.

**The colouring and the coarse topology.** Let
$c=(c_1,c_2):X\to\{0,1,2\}^2$ be a colouring. It is *rich* if for all finite
sets $F\subseteq\Gamma$ and $s\subseteq X$ and every
$f:F\to\{0,1,2\}^2$ there is a point $x\in X\setminus s$ with $c(gx)=f(g)$ for
all $g\in F$. For $x\in X$ and a finite set $F\subseteq\Gamma$ let
$$
N_F(x)=\{y\in X: c_1(gy)=c_1(gx)\text{ for all }g\in F\text{ with }c_1(gx)\ne 2\}.
$$
In the *coarse topology* of $c$ a set $U$ is open if each $x\in U$ has a finite
$F$ with $N_F(x)\subseteq U$. Since $N_F(x)\cap N_E(x)=N_{F\cup E}(x)$, this is a
topology. Fix a rich colouring $c$, a point $p\in X$ and a set $S\subseteq X$ as
in the theorem on [colourings with a test set](results/colouring.md).

**The topology.** Put $S'=S$ if the space is to have a compact test set, and
$S'=\varnothing$ otherwise. Give $X$ a topology as in the theorem on
[the four topologies](results/topologies.md). Among its properties are the
following.

* The [homeomorphisms](../../glossary/homeomorphism-group.md) of $X$ are exactly
  the motions.
* The topology is Hausdorff or hyperconnected, as chosen.
* The set $\{p\}\cup S'$ is compact. If $S'=\varnothing$, then all compact
  subsets of $X$ are finite.

## Description

Every one of these spaces has an [uncountable](values/not-countable-homeomorphism-group.md)
homeomorphism group in which [every element has finite order](values/torsion-homeomorphism-group.md).
Nevertheless any ordered pair of distinct points can be carried to any other, so the spaces are
[strongly 2-homogeneous](values/strongly-2-homogeneous.md). They are infinite
[connected](results/topologies.md) spaces, and they are
[not strongly locally homogeneous](values/not-strongly-locally-homogeneous.md).
The closures of two nonempty open sets [always meet](results/topologies.md), and hence the spaces are
[not Urysohn](../../theorems/anti-urysohn-urysohn-imply-subsingleton.md).

Each of the four choices settles one further property.

* Every projective motion fixes a point, which gives the
  [fixed point property for homeomorphisms](values/homeomorphism-fixed-point-property.md).
  Translations show that it [fails](values/not-homeomorphism-fixed-point-property.md)
  in the affine case.
* Over the countable basis the space is [countable](values/countable.md). Over
  the uncountable basis it is [not separable](values/not-separable.md), and then it is
  [countable dense homogeneous](../../theorems/not-separable-implies-countable-dense-homogeneous.md)
  for lack of countable dense sets.
* The topology is [Hausdorff](values/t2.md) or
  [hyperconnected](values/hyperconnected.md).
* With a test set the
  [compact-open topology makes the homeomorphism group a topological group](values/compact-open-homeo-group.md),
  since it is discrete. Without one it
  [does not](values/not-compact-open-homeo-group.md).
