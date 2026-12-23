---
name: Space of pairs of the Pixley–Roy space of the line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PairedPixleyRoy.Pairs
  module: TopologyByExample.Spaces.PairedPixleyRoy
forms:
  subject: the space of pairs of the Pixley–Roy space of the line
---
## Definition

Let $Z$ be the [Pixley–Roy space of the real line](../pixley-roy-line/index.md). There is a map $\sigma:Z\to Z$ with $\sigma\circ\sigma=\mathrm{id}$ and the following property: for all nonempty open sets $U,V\subseteq Z$ and every countable set $D\subseteq Z$ there is a point $z\in U\setminus D$ with $\sigma(z)\in V$. The [existence of such a map](results/pairing.md) follows by a transfinite recursion of length $\mathfrak c$. We fix one.

The points of the space $X$ are the sets $\{z,\sigma(z)\}$ with $z\in Z$. For open $U\subseteq Z$ let $U^*$ be the set of all points of $X$ that are contained in $U$. Since $U^*\cap V^*=(U\cap V)^*$, these sets are a base of a topology on $X$. If $U\ne\emptyset$, then $U^*\ne\emptyset$ by the property of $\sigma$ for $V=U$.

## Description

The closures of any two nonempty open subsets of $X$ [meet](results/closures-meet.md). So $X$ is [strongly connected](strongly-connected.md) and [not Urysohn](urysohn.md), but it is [Hausdorff](t2.md) and [semiregular](semiregular.md). It is also [locally connected](locally-connected.md).

Like $Z$, the space is [first countable](first-countable.md) and [metacompact](metacompact.md) and satisfies the [countable chain condition](countable-chain-condition.md), but it is neither [separable](separable.md) nor [Lindelöf](lindelof.md), and it is [meagre in itself](second-category.md). Every [separable subspace is countable](separable.md), and $X$ is [totally path disconnected](totally-path-disconnected.md). But if countably many points are removed, a [connected space](has-countable-dispersion-set.md) remains.
