---
name: Two convex hulls of the Franklin–Rajagopalan space glued along the indices
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubledTowerHull
  module: TopologyByExample.Spaces.TowerHull
forms:
  subject: the space of two convex hulls of the Franklin–Rajagopalan space glued along the indices
---
## Definition

Let $X$ be the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md), and let $K\subseteq\mathbb R^X$, $c\colon X\to K$ and $A=\{c(\alpha):\alpha<\tau\}$ be as on the page of the [refined convex hull of the Franklin–Rajagopalan space](../refined-tower-hull/index.md). So $K$ is the closed convex hull of the points $c(x)$, and $A$ consists of the points $c(\alpha)$ for the indices $\alpha$. The closure of $A$ is $A\cup\{0\}$, and $0\notin A$.

The space consists of two [sheets over $K$ glued along $A$](../../glossary/sheets-glued-along-a-set.md), with the labels $0$ and $1$. Its points are the points of $A$ and the pairs $(f,l)$ with $f\in K\setminus A$ and $l\in\{0,1\}$. Let $\pi$ be the map to $K$ with $\pi(a)=a$ for $a\in A$ and $\pi(f,l)=f$. The sets $\pi^{-1}(V)$, with $V$ open in $K$ and $a\in V$, are a neighbourhood base at $a\in A$. The sets $(V\setminus A)\times\{l\}$, with $V$ open in $K$ and $f\in V$, are a neighbourhood base at $(f,l)$.

## Description

The space is [Hausdorff](t2.md) and [semiregular](semiregular.md), but [not Urysohn](urysohn.md): the points $(0,0)$ and $(0,1)$ over the origin of $\mathbb R^X$ do not have disjoint closed neighbourhoods. It is [separable](separable.md), [sequentially compact](sequentially-compact.md), [path connected](path-connected.md) and [locally path connected](locally-path-connected.md). It [does not have countable tightness](countable-tightness.md).

With one sheet instead of two, the result is the [refined convex hull of the Franklin–Rajagopalan space](../refined-tower-hull/index.md).
