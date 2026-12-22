---
name: Two parabolic caps glued along a sequence
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubledParabolicCap
  module: TopologyByExample.Spaces.ParabolicSheets
forms:
  subject: the space of two parabolic caps glued along a sequence
---
## Definition

Let $K=\{(x,y)\in\mathbb R^2:x^2\le y\le1\}$, with the topology of the plane. Let $p=(0,0)$ and $a_n=\left(\frac1{n+1},\frac1{(n+1)^2}\right)$ for $n\in\mathbb N$, and let $A=\{a_n:n\in\mathbb N\}$. The set $K$ is convex and closed, and $a_n\to p$.

The space consists of two [sheets over $K$ glued along $A$](../../glossary/sheets-glued-along-a-set.md), with the labels $0$ and $1$. Its points are the points $a_n$ and the pairs $(z,l)$ with $z\in K\setminus A$ and $l\in\{0,1\}$. Let $\pi$ be the map to $K$ with $\pi(a_n)=a_n$ and $\pi(z,l)=z$. The sets $\pi^{-1}(V)$, with $V$ open in $K$ and $a_n\in V$, are a neighbourhood base at $a_n$. The sets $(V\setminus A)\times\{l\}$, with $V$ open in $K$ and $z\in V$, are a neighbourhood base at $(z,l)$.

The set $K$ has the following two properties.

- *The points $(x,x^2)$ in $K$ are extreme points of $K$.* Let $(x,x^2)=su+(1-s)v$ with $u,v\in K$ and $0<s<1$. If $u_1\neq v_1$, then strict convexity of the square gives $x^2<su_1^2+(1-s)v_1^2\le su_2+(1-s)v_2=x^2$, a contradiction. So $u_1=v_1=x$. Then $u_2,v_2\ge x^2$ and $su_2+(1-s)v_2=x^2$, which gives $u_2=v_2=x^2$.
- *The set $K\setminus(A\cup\{p\})$ is dense in $K$.* Every nonempty open subset of the convex set $K$ contains a segment with more than one point, since $K$ has more than one point. So it is uncountable, whereas $A\cup\{p\}$ is countable.

## Description

The space is [Hausdorff](t2.md) and [semiregular](semiregular.md), but [not Urysohn](urysohn.md): the points $(p,0)$ and $(p,1)$ do not have disjoint closed neighbourhoods. It is [second countable](second-countable.md) and [σ-compact](sigma-compact.md), [path connected](path-connected.md) and [locally path connected](locally-path-connected.md). It is [pseudocompact](pseudocompact.md).

With one sheet instead of two, the result is the [parabolic cap with a deleted sequence](../parabolic-cap-deleted-sequence/index.md).
