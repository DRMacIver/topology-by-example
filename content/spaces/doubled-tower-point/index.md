---
name: Two compact Franklin–Rajagopalan spaces glued along the indices
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.DoubledTowerPoint.not_t25Space)"}
lean:
  type: TopologyByExample.DoubledTowerPoint
  module: TopologyByExample.Spaces.DoubledTowerPoint
forms:
  subject: the space of two compact Franklin–Rajagopalan spaces glued along the indices
---
## Definition

Let $X$ be the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md), whose points are the natural numbers and the indices $\alpha<\tau$. Let $X^*=X\cup\{\infty\}$ be its [one-point compactification](../compact-franklin-rajagopalan/index.md), and let $A$ be the set of indices.

The space consists of two [sheets over $X^*$ glued along $A$](../../glossary/sheets-glued-along-a-set.md), with the labels $0$ and $1$. Its points are the indices and the pairs $(n,l)$ and $(\infty,l)$ with $n\in\mathbb N$ and $l\in\{0,1\}$. Let $\pi$ be the map to $X^*$ with $\pi(\alpha)=\alpha$ for the indices $\alpha$ and $\pi(x,l)=x$. The points $(n,l)$ are isolated. The sets $\pi^{-1}(V)$, with $V$ open in $X^*$ and $\alpha\in V$, are a neighbourhood base at $\alpha$. The sets $(V\setminus A)\times\{l\}$, with $V$ an open neighbourhood of $\infty$ in $X^*$, are a neighbourhood base at $(\infty,l)$.

## Description

The space is [Hausdorff](t2.md) and [semiregular](semiregular.md), but [not Urysohn](urysohn.md): the points $(\infty,0)$ and $(\infty,1)$ do not have disjoint closed neighbourhoods. It is [totally disconnected](totally-disconnected.md) and [scattered](scattered.md), [separable](separable.md) and [sequentially compact](sequentially-compact.md). It is not totally separated, since [totally separated spaces are Urysohn](../../theorems/totally-separated-implies-urysohn.md).
