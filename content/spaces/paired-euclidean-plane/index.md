---
name: Space of pairs of points of the plane
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PairedEuclideanPlane.Pairs
  module: TopologyByExample.Spaces.PairedEuclideanPlane
forms:
  subject: the space of pairs of points of the plane
---
## Definition

Let $Z=\mathbb R^2$ be the plane. There is a map $\sigma:Z\to Z$ with $\sigma\circ\sigma=\mathrm{id}$ such that $\sigma(z)\ne z$ for only countably many $z$, and such that for all nonempty open sets $U,V\subseteq Z$ there is a point $z\in U$ with $\sigma(z)\in V$. [Such a map exists](results/pairing.md), and we fix one.

The points of the space $X$ are the sets $\{z,\sigma(z)\}$ with $z\in Z$. For open $U\subseteq Z$ let $U^*$ be the set of all points of $X$ that are contained in $U$. Since $U^*\cap V^*=(U\cap V)^*$, these sets are a base of a topology on $X$. If $U\ne\emptyset$, then $U^*\ne\emptyset$ by the property of $\sigma$ for $V=U$.

## Description

The closures of any two nonempty open subsets of $X$ [meet](results/closures-meet.md). So $X$ is [strongly connected](strongly-connected.md) and [not Urysohn](urysohn.md), but it is [Hausdorff](t2.md) and [semiregular](semiregular.md). There are many [paths](results/paths.md) in $X$, because two points of an open disc can be joined in the disc by a path that avoids a given countable set. Therefore $X$ is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md), and it has [no countable dispersion set](has-countable-dispersion-set.md).

The space is [second countable](second-countable.md) and of the [second category](second-category.md). It is [not σ-compact](sigma-compact.md). It is [not countably metacompact](countably-metacompact.md), although it is [Lindelöf](../../theorems/second-countable-implies-lindelof.md).
