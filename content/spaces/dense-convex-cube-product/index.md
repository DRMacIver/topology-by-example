---
name: Product of a dense countably compact convex set with the continuum cube
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DenseConvexSet × TopologyByExample.ContinuumCube
  module: TopologyByExample.Spaces.DenseConvexCubeProduct
forms:
  subject: the product of a dense countably compact convex set with the continuum cube
---
## Definition

Let $I=[0,1]$ and let $Q=I^I$ be the [continuum cube](../continuum-cube/index.md). It is compact, Hausdorff and separable. Fix a countable dense set $D\subseteq Q$ and an ultrafilter $\mathcal U$ on $\mathbb N$ that contains every set with finite complement. Every sequence $(x_n)$ in the compact Hausdorff space $Q$ has a unique *$\mathcal U$-limit*, the point $x$ such that $\{n:x_n\in O\}\in\mathcal U$ for every neighbourhood $O$ of $x$.

Let $C$ be the smallest subset of $Q$ that contains $D$, is convex and contains the $\mathcal U$-limit of every sequence in $C$. It is the intersection of all subsets with these three properties. The space is the product $C\times Q$.

## Description

The set $C$ is dense in $Q$, and it is a proper subset, since [it has at most $\mathfrak c$ points](results/cardinality.md). It is countably compact, because the $\mathcal U$-limit of a sequence is a cluster point of it.

The space is $T_1$ and [completely regular](completely-regular.md), [separable](separable.md) and [countably compact](countably-compact.md). It is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md), since it is a convex set. It is [not normal](normal.md), [not sequentially compact](sequentially-compact.md) and [not weakly locally compact](weakly-locally-compact.md).
