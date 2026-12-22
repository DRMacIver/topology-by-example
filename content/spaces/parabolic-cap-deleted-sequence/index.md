---
name: Parabolic cap with a deleted sequence
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ParabolicCap
  module: TopologyByExample.Spaces.ParabolicSheets
forms:
  subject: the parabolic cap with a deleted sequence
---
## Definition

Let $K=\{(x,y)\in\mathbb R^2:x^2\le y\le1\}$, with the topology of the plane. Let $p=(0,0)$ and $a_n=\left(\frac1{n+1},\frac1{(n+1)^2}\right)$ for $n\in\mathbb N$, and let $A=\{a_n:n\in\mathbb N\}$. The set $K$ is convex and closed, and $a_n\to p$.

The points of the space are those of $K$. A set $U$ is open if it is open in the plane topology of $K$, or if it is the union of such a set and a set $V\setminus A$ with $V$ open in $K$. So the points other than $p$ keep their neighbourhoods in $K$, because $A\cup\{p\}$ is closed in $K$, and the sets $V\setminus A$, with $V$ an open neighbourhood of $p$ in $K$, are a neighbourhood base at $p$. In other words, the space consists of [sheets over $K$ glued along $A$](../../glossary/sheets-glued-along-a-set.md) with one label. Let $\pi$ be the identity map to $K$ with the plane topology, which is continuous.

The set $K$ has the following two properties.

- *The points $(x,x^2)$ in $K$ are extreme points of $K$.* Let $(x,x^2)=su+(1-s)v$ with $u,v\in K$ and $0<s<1$. If $u_1\neq v_1$, then strict convexity of the square gives $x^2<su_1^2+(1-s)v_1^2\le su_2+(1-s)v_2=x^2$, a contradiction. So $u_1=v_1=x$. Then $u_2,v_2\ge x^2$ and $su_2+(1-s)v_2=x^2$, which gives $u_2=v_2=x^2$.
- *The set $K\setminus(A\cup\{p\})$ is dense in $K$.* Every nonempty open subset of the convex set $K$ contains a segment with more than one point, since $K$ has more than one point. So it is uncountable, whereas $A\cup\{p\}$ is countable.

## Description

The space is [functionally Hausdorff](functionally-hausdorff.md), but [not regular](regular.md) and [not semiregular](semiregular.md): the point $p$ cannot be separated from the closed set $A$. It is [second countable](second-countable.md) and [σ-compact](sigma-compact.md), [path connected](path-connected.md) and [locally path connected](locally-path-connected.md). The space is [pseudocompact](pseudocompact.md). It is not compact, because [compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md), and a normal space in which points are closed is regular.
