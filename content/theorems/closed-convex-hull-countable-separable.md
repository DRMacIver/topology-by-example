---
name: The closed convex hull of a countable set is separable
kind: general
status: lean
lean: TopologyByExample.separableSpace_closure_convexHull
---
## Statement

Let $E$ be a real topological vector space and let $D\subseteq E$ be countable. Then the closure of the convex hull of $D$ is a [separable](../properties/separable.md) subspace of $E$.

## Proof

For $n\in\mathbb N$ let $\Delta_n$ be the set of $w\in\mathbb R^n$ with $w_i\ge0$ for all $i$ and $\sum_iw_i=1$. As a subspace of $\mathbb R^n$ it has a countable dense subset $W_n$. For $z\in D^n$ the map $w\mapsto\sum_iw_iz_i$ from $\Delta_n$ to $E$ is continuous. The convex hull of $D$ is the union of the images of these maps, for all $n$ and $z\in D^n$. Let $Q$ be the union of the images of the sets $W_n$ under the same maps. It is a countable subset of the convex hull. By continuity its closure contains the convex hull, and hence the closure of the convex hull. $\blacksquare$
