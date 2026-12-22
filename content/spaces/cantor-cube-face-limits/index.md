---
name: Cantor cube with limit points for faces
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨.top 0 0⟩"}
  - {condition: nontrivial, status: lean, lean: "⟨⟨.top 0 0, .top 0 1, nofun⟩⟩"}
lean:
  type: TopologyByExample.CubeFaces.Space
  module: TopologyByExample.Spaces.CantorCubeFaceLimits
forms:
  subject: the Cantor cube with limit points for faces
---
## Definition

*The faces.* Let $C=\{0,1\}^{\mathbb N^{\mathbb N}}$, with one coordinate for each function
$\alpha\colon\mathbb N\to\mathbb N$. This compact Hausdorff space is separable, because its index set has the cardinality
of the continuum. Fix a dense sequence $(d_n)_{n\in\mathbb N}$ in $C$. For $n,m\in\mathbb N$ let
$$
  F_{n,m}=\{y\in C:y(\alpha)=d_n(\alpha)\text{ for all }\alpha\text{ with }\alpha(n)\le m\}.
$$
This is a closed subset of $C$ containing $d_n$, and $F_{n,m+1}\subseteq F_{n,m}$. The coordinates $\alpha$ with
$\alpha(n)\le m$ are *fixed* on $F_{n,m}$, and the others are *free*. Changing a point of $F_{n,m}$ at a free coordinate
gives another point of $F_{n,m}$.

Let $O\subseteq C$ be open with $d_n\in O$. Then $O$ contains all points that agree with $d_n$ on some finite set $A$
of coordinates. So $F_{n,m}\subseteq O$ as soon as $m\ge\alpha(n)$ for all $\alpha\in A$.

A set $T\subseteq C$ is *dense in* $F_{n,m}$ if $T\cap F_{n,m}$ is a dense subset of the subspace $F_{n,m}$.

*The space.* Let $X=C\cup\{z_{n,m}:n,m\in\mathbb N\}$ with distinct further points $z_{n,m}$. A set $U\subseteq X$ is
open if the following hold.

1. The set $U\cap C$ is open in $C$.
2. If $d_n\in U$, then $z_{n,m}\in U$ for all but finitely many $m$.
3. If $z_{n,m}\in U$, then $U\cap C$ is dense in $F_{n,m}$.

The intersection of two open sets satisfies (3), because the intersection of two dense open subsets of $F_{n,m}$ is
dense. So these sets form a topology. For every open $O\subseteq C$ the set $O\cup\{z_{n,m}:F_{n,m}\subseteq O\}$ is
open in $X$. Hence $C$ carries its usual topology as a subspace of $X$. For each $n$ the points $z_{n,m}$ converge to
$d_n$ as $m\to\infty$.

## Description

The space is the union of the increasing compact sets $C\cup\{z_{n,m}:n<N\}$, which [detect closed
sets](k-omega-1-space.md). The set $C$ is [compact and not closed](kc-space.md). All the same the space has [the same
compact sets](results/compact-sets.md) as a finer Hausdorff topology. So it is [coherent](coherent.md) and
[well-filtered](well-filtered.md), but [not a $k_2$-space](k2-space.md). Its [retracts are
closed](closed-retracts.md).

No compact set [has interior points](nowhere-locally-compact.md), although the space is
[strongly Choquet](strongly-choquet.md). It is also [semiregular](semiregular.md). It follows that the space is
[not Rothberger](../../theorems/choquet-rothberger-semiregular-compact-neighbourhood.md).
