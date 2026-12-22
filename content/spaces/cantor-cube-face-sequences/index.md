---
name: Cantor cube with limits of sequences in faces
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨.top 0 0⟩"}
  - {condition: nontrivial, status: lean, lean: "⟨⟨.top 0 0, .top 0 1, nofun⟩⟩"}
lean:
  type: TopologyByExample.CubeFaces.SeqSpace
  module: TopologyByExample.Spaces.CantorCubeFaceSequences
forms:
  subject: the Cantor cube with limits of sequences in faces
---
## Definition

*The faces.* Let $C=\{0,1\}^{\mathbb N^{\mathbb N}}$, with one coordinate for each function
$\alpha\colon\mathbb N\to\mathbb N$. This compact Hausdorff space is separable, because its index set has the
cardinality of the continuum. Fix a dense sequence $(d_n)_{n\in\mathbb N}$ in $C$. For $n,m\in\mathbb N$ let
$$
  F_{n,m}=\{y\in C:y(\alpha)=d_n(\alpha)\text{ for all }\alpha\text{ with }\alpha(n)\le m\}.
$$
This is a closed subset of $C$ containing $d_n$, and $F_{n,m+1}\subseteq F_{n,m}$. The coordinates $\alpha$ with
$\alpha(n)\le m$ are *fixed* on $F_{n,m}$, and the others are *free*. If $O\subseteq C$ is open and $d_n\in O$, then
$F_{n,m}\subseteq O$ for all but finitely many $m$, because $O$ contains all points that agree with $d_n$ on some
finite set of coordinates.

*Changes.* For $l\in\mathbb N$ let $\kappa_l\colon\mathbb N\to\mathbb N$ be the constant function with value $l$. For
$x\in C$ let $x^{(l)}$ be the point that differs from $x$ exactly at the coordinate $\kappa_l$. The points $x^{(l)}$
are distinct and converge to $x$ as $l\to\infty$. If $x\in F_{n,m}$ and $l>m$, then $x^{(l)}\in F_{n,m}$.

*The sequences.* For all $n,m\in\mathbb N$ we choose points $q_{n,m,i}\in F_{n,m}\setminus F_{n,m+1}$, where
$i\in\mathbb N$, such that

- the set $\{q_{n,m,i}:i\in\mathbb N\}$ is dense in $F_{n,m}$, and
- if $(n,m)\ne(k,j)$, then $q_{n,m,i}$ and $q_{k,j,i'}$ differ at infinitely many of the coordinates $\kappa_l$.

To find them, let $A_{n,m}$ be pairwise disjoint infinite subsets of $\mathbb N$. Start with the point $d_i$, and
replace its values at the fixed coordinates of $F_{n,m}$ by those of $d_n$. Then change the value, if necessary, at
two kinds of free coordinates. At the coordinate $\alpha$ with $\alpha(n)=m+1$ and $\alpha(k)=i$ for $k\neq n$ the new
value is different from that of $d_n$. At $\kappa_l$ with $l\ge i+m+2$ the new value is $1$ if $l\in A_{n,m}$ and $0$
otherwise. Any given finite set of coordinates is affected by these changes for only finitely many $i$. Since every
nonempty open subset of $C$ contains $d_i$ for infinitely many $i$, the resulting points are dense in $F_{n,m}$.

Let $b_{n,m,i}(l)$ be the point $x^{(m+1+l)}$ for $x=q_{n,m,i}$. This is a sequence of distinct points of $F_{n,m}$
that converges to $q_{n,m,i}$ in $C$. For $(n,m)\ne(k,j)$ the sets $\{q_{n,m,i}\}\cup\{b_{n,m,i}(l):l\in\mathbb N\}$
and $\{q_{k,j,i'}\}\cup\{b_{k,j,i'}(l):l\in\mathbb N\}$ are disjoint, because two members of the same set differ at no
more than two coordinates.

*The space.* Let $X=C\cup\{z_{n,m}:n,m\in\mathbb N\}$ with distinct further points $z_{n,m}$. A set $U\subseteq X$ is
open if the following hold.

1. The set $U\cap C$ is open in $C$.
2. If $d_n\in U$, then $z_{n,m}\in U$ for all but finitely many $m$.
3. If $z_{n,m}\in U$, then for each $i$ the set $U$ contains $b_{n,m,i}(l)$ for all but finitely many $l$.

These sets form a topology. For every open $O\subseteq C$ the set $O^{*}=O\cup\{z_{n,m}:F_{n,m}\subseteq O\}$ is open
in $X$. Hence $C$ carries its usual topology as a subspace of $X$. If $O$ and $O'$ are disjoint, then so are $O^{*}$
and $(O')^{*}$. For each $n$ the points $z_{n,m}$ converge to $d_n$ as $m\to\infty$, and for all $n,m,i$ the points
$b_{n,m,i}(l)$ converge to $z_{n,m}$ as $l\to\infty$.

*Density.* If $U$ is open and $z_{n,m}\in U$, then $U\cap F_{n,m}$ is dense in $F_{n,m}$. Indeed, let $W\subseteq C$
be an open set that meets $F_{n,m}$. Then $q_{n,m,i}\in W$ for some $i$, and $b_{n,m,i}(l)\in W\cap U$ for all large
$l$.

*Closed sets.* A closed subset of $C$ is closed in $X$ if it contains only finitely many members of each sequence
$b_{n,m,i}$. In particular, finite subsets of $C$ are closed in $X$. More generally, a set $D\subseteq X$ with finite
trace $D\cap C$ is closed if $d_n\notin D$ implies $z_{n,m}\notin D$ for all but finitely many $m$.

## Description

The space is the union of the increasing compact sets $C\cup\{z_{n,m}:n<N\}$, which [detect closed
sets](k-omega-1-space.md). It is a [$k_2$-space](k2-space.md), but it is [not coherent](coherent.md). It is
[sober](sober.md), and its [retracts are closed](closed-retracts.md).

No compact set [has interior points](nowhere-locally-compact.md), although the space is [strongly
Choquet](strongly-choquet.md). It is also [semiregular](semiregular.md). It follows that the space is [not
Rothberger](../../theorems/choquet-rothberger-semiregular-compact-neighbourhood.md).

The definition is a variant of that of the [Cantor cube with limit points for
faces](../cantor-cube-face-limits/index.md), where a neighbourhood of $z_{n,m}$ is only required to be dense in
$F_{n,m}$.
