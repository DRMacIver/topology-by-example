---
name: Space of pairs of points of the absolute of the Cantor set
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PairedCantorAbsolute.Pairs
  module: TopologyByExample.Spaces.PairedCantorAbsolute
forms:
  subject: the space of pairs of points of the absolute of the Cantor set
---
## Definition

Let $Z$ be the [Iliadis absolute](../../operators/iliadis-absolute.md) of the [Cantor set](../cantor-set/index.md). It is an [extremally disconnected Hausdorff space](../../theorems/iliadis-absolute-separation.md). Let $\pi:Z\to C$ be the projection to the Cantor set $C$. It is a closed continuous surjection with compact fibres, and so $Z$ is compact. Every nonempty open subset of $Z$ contains a set $\pi^{-1}(A)$ with $A\subseteq C$ open and nonempty: the sets of all $(x,u)\in Z$ with $u(A)=1$, for $A$ regular open, form a base of $Z$, and such a set contains $\pi^{-1}(A)$. In particular $Z$ has no isolated points. There is a map $\sigma:Z\to Z$ with $\sigma\circ\sigma=\mathrm{id}$ such that for every sequence $a_0,a_1,\dots$ in $Z$ there are a free ultrafilter $u$ on $\mathbb N$ and a point $z\in Z$ with
$$\lim_{n\to u}a_n=z\quad\text{and}\quad\lim_{n\to u}\sigma(a_n)=\sigma(z),$$
and such that for all nonempty open sets $U,V\subseteq Z$ there is a point $z\in U$ with $\sigma(z)\in V$. [Such a map exists](results/pairing.md), and we fix one.

The points of the space $X$ are the sets $\{z,\sigma(z)\}$ with $z\in Z$. For open $U\subseteq Z$ let $U^*$ be the set of all points of $X$ that are contained in $U$. Since $U^*\cap V^*=(U\cap V)^*$, these sets are a base of a topology on $X$. If $U\ne\emptyset$, then $U^*\ne\emptyset$ by the property of $\sigma$ for $V=U$.

## Description

The closures of any two nonempty open subsets of $X$ [meet](results/closures-meet.md). So $X$ is [strongly connected](strongly-connected.md) and [not Urysohn](urysohn.md), but it is [Hausdorff](t2.md), [semiregular](semiregular.md) and [locally connected](locally-connected.md).

The space is [countably compact](countably-compact.md), because every sequence of points $\{a_n,\sigma(a_n)\}$ has a cluster point that is obtained from limits of $a_n$ and $\sigma(a_n)$ along the same ultrafilter. It is also of the [second category](second-category.md). Nevertheless its [convergent sequences are eventually constant](sequentially-discrete.md). It is [separable](separable.md), and it has [$2^{\mathfrak c}$ points](cardinality-2-to-c.md).
