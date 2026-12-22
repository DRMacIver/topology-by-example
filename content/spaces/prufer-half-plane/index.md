---
name: Prüfer half-plane
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenProblems.Solutions.Sweep30E1.PruferHalf
  module: TopologyByExample.Spaces.PrueferHalfPlane
forms:
  subject: the Prüfer half-plane
---
## Definition

The set $P$ consists of the points $(x,y)\in\mathbb R^2$ with $y>0$, which form the *upper half-plane*, and of points $[a,u]$ for $a,u\in\mathbb R$, the *boundary points*. For $a\in\mathbb R$ let $\varphi_a\colon\mathbb R\times[0,\infty)\to P$ be the injective map
$$\varphi_a(u,y)=(a+uy,\,y)\ \text{ for }y>0,\qquad \varphi_a(u,0)=[a,u].$$
A set $V\subseteq P$ is open if $\varphi_a^{-1}(V)$ is open in $\mathbb R\times[0,\infty)$ for every $a\in\mathbb R$. The space $P$ is the **Prüfer half-plane**.

For $a\ne b$ the map $\varphi_b^{-1}\circ\varphi_a$ is a homeomorphism of $\mathbb R\times(0,\infty)$ onto itself, and the image of $\varphi_a$ contains no boundary point $[b,u]$. So $\varphi_a$ is a homeomorphism onto an open subset of $P$, the *chart* at $a$. On the upper half-plane the topology of $P$ is the usual one. For fixed $a$ and $u$ the points $(a+uy,y)$, which lie on a line through $(a,0)$, converge to $[a,u]$ as $y\to0$. So each point $(a,0)$ of the axis is replaced by a line of boundary points, one for each direction $u$ of approach.

## Description

The space is [Hausdorff](t2.md) and is covered by open copies of $\mathbb R\times[0,\infty)$. So it is a surface with boundary, except that it does not have a countable base. It is [weakly locally compact](weakly-locally-compact.md), [first countable](first-countable.md) and [locally path connected](locally-path-connected.md). It is also [path connected](path-connected.md) and [separable](separable.md).

It is [not normal](normal.md): the points $[a,0]$ form a closed discrete subset of cardinality $\mathfrak c$. It is regular, since it is Hausdorff and weakly locally compact. Since [regular Lindelöf spaces are normal](../../theorems/regular-lindelof-implies-normal.md), it is not Lindelöf, and so it has no countable base.
