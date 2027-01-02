---
name: 'Fused contact topologies'
parameters: 'a countable algebraically closed field $K$ of characteristic other than $2$'
conditions:
  - id: characteristic-zero
    statement: '$K$ has characteristic zero'
    lean: 'CharZero K'
  - id: periodic
    statement: 'every projective permutation over $K$ has finite order'
    lean: '(∀ g : TopologyByExample.ProjectiveAction.projective K, ∃ n : ℕ, 0 < n ∧ g ^ n = 1)'
lean:
  binders: '(K : Type) [Field K] [IsAlgClosed K] [NeZero (@OfNat.ofNat K 2 _)] [Countable K]'
  space: 'TopologyByExample.ContactRigid.FusedContact K'
  module: TopologyByExample.Spaces.ContactRigid.FusedSpace
forms:
  subject: 'a fused contact topology'
---
## Definition

Let $H$ be the group of finitary permutations of $\mathbb N\times\mathbb N$,
acting on the set $W$ of [words](../../theorems/finitary-permutations-words.md).
Let $K$ be a countable algebraically closed field of characteristic other than
$2$. Let $G$ be the product of $H$ and the group of
[projective permutations](../../theorems/projective-line-permutations.md) of
the projective line $P(K)$. It acts coordinatewise on $X=W\times P(K)$. This
action is [transitive, and $G$ and $X$ are countable](results/relation.md).

For $x,y\in X$ write $x\mathrel R y$ if $x$ and $y$ have the same coordinate
in $P(K)$ and their words agree after the letters $0$ and $1$ are identified.
This is an equivalence relation preserved by $G$. Let $z\in X$ be a point with
second coordinate $\infty$. By [facts about this relation](results/relation.md)
there is an infinite $D\subseteq X$ containing only finitely many points of
each class, such that for each $g\ne1$ there are only finitely many $x\in D$
with $gx\mathrel R x$.

Fix a [colouring $c=(t,m):X\to\{0,1,2\}^2$ compatible with $R$](../../theorems/compatible-rich-colourings.md),
rich on $D$, with $c(z)=(2,0)$. It has the following properties.

* If $x\mathrel R y$ and neither $t(x)$ nor $t(y)$ is $2$, then $t(x)=t(y)$.
* For $x\ne y$ there is $g\in G$ with $t(gx)=0$ and $t(gy)\ne0$, and with
  $t(gy)=1$ if $x$ and $y$ are not related.

Give $X$ the [coarse topology](../../theorems/rich-colouring-closures.md),
with subbase
$$
\{x:t(gx)=i\}\qquad(g\in G,\ i\in\{0,1\}).
$$
By the facts about $R$ the action of $G$ also meets the last assumption of the
theorem on [compatible colourings](../../theorems/compatible-rich-colourings.md)
at $z$. The last property of $c$ given by that theorem is the assumption of the
theorem on
[sequences tending to the identity](../../theorems/escaping-sequence-from-arrays.md).
So there is a sequence $(u_n)$ in $G$ such that

* $c(u_n^{-1}z)=(2,2)$ for all $n$,
* for each $x$ the sequence $(u_nx)$ is injective from some index on and
  converges to $x$ in the coarse topology, and
* for all $a\in G$ and $x\in X$ we have $m(au_nx)=0$ for all large $n$.

Let $p$ be a
[marked ultrafilter](../../theorems/rich-colouring-marked-ultrafilter.md) at
$z$. It is free, converges to $z$ in the coarse topology, contains
$\{m=1\}$, and contains $\{x:m(gx)=0\}$ for each $g\ne1$. Let $q$ be a free
ultrafilter on $\mathbb N$ such that, for every $f:\mathbb N\to X$ injective
from some index on, the image $f_*q$ is free and is
[not an image of $p$ under any map $X\to X$](../../theorems/ultrafilter-independent-of-pushforwards.md).
Let $F$ consist of the ultrafilters $g_*p$ for $g\in G$, and the images
$q_{a,x}$ of $q$ under $n\mapsto au_nx$ for $a\in G$ and $x\in X$.

The *fused contact topology* on $X$ is the
[refinement](../../theorems/ultrafilter-refinement-closures.md) of the coarse
topology by $F$. Its basic open sets are the intersections $V\cap L$, where
$V$ is open in the coarse topology and $L$ belongs to every member of $F$.
The topology depends on the choices made, which are fixed for each $K$.

## Description

The homeomorphisms are [exactly the elements of $G$](results/homeomorphisms.md).
The space is [T₁](values/t1.md) and [connected](../../theorems/countable-homeomorphism-group-homogeneous-hfpp-implies-connected.md) but
[not Hausdorff](values/not-hausdorff.md), since distinct points related by $R$
have no disjoint neighbourhoods. It is [homogeneous](values/homogeneous.md)
but [not bihomogeneous](values/not-bihomogeneous.md), and every homeomorphism
[has a fixed point](values/fixed-point.md). Its homeomorphism group is
[countable](values/countable-group.md) and is
[not a topological group](values/compact-open.md) in the compact-open topology.
This group is [torsion](values/torsion.md) if all projective permutations
over $K$ have finite order, and [not torsion](values/not-torsion.md) if $K$
has characteristic zero.
