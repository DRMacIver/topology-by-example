---
name: Point-finite neighbourhood assignments
kind: general
status: lean
lean: TopologyByExample.metacompactSpace_of_pointFinite_nhds
concerns: {properties: [metacompact]}
---
## Statement

Suppose that each point $x$ of a space $X$ has an open neighbourhood $O(x)$ such that for every $y\in X$ the set $\{x\in X:y\in O(x)\}$ is finite. Then $X$ is [metacompact](../properties/metacompact.md).

## Proof

Let $\mathcal U$ be an open cover and choose $U_x\in\mathcal U$ with $x\in U_x$ for every $x$. The sets $O(x)\cap U_x$ form an open refinement that covers $X$. A point $y$ lies in $O(x)\cap U_x$ for only finitely many $x$, so the refinement is point-finite. $\blacksquare$
