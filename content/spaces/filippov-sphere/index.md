---
name: Filippov’s resolved sphere
aliases: [Filippov compactum]
construction: base
requires: [ch]
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.FilippovSphere.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.FilippovSphere.Space required_pos_ch
  module: TopologyByExample.Spaces.LSpaces.SphereCardinals
forms:
  subject: Filippov’s resolved sphere
references:
- {source: pearl-2007-open-problems-ii, locator: "Gruenhage and Moore, p. 151", note: "The example obtained by replacing the points of a Luzin set on the sphere by circles."}
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Let $D$ be the open unit disk in $\mathbb C$ and choose a Luzin set $L\subset D$. Thus $L$ is uncountable and meets each meagre subset of $D$ in a countable set.

Take [Filippov’s blown-up disk](../filippov-disk/index.md) $F(L)$ with its projection $\pi$ to the closed disk. Over each $p\in L$ a circle records the direction of approach to $p$. Write $U=\pi^{-1}(D)$. **Filippov’s resolved sphere** is the one-point compactification $X=U\cup\{\infty\}$. The [quotient map](results/collapse.md) $q:F(L)\to X$ collapses the boundary to one point.

The one-point compactification of $D$ is a two-sphere $S^2$. Identify $D$ with the complement of a pole by mapping it radially onto the plane and then using inverse stereographic projection. Write $j$ for this identification and define the [projection](results/projection.md) $P:X\to S^2$ by $j\circ\pi$ on $U$, sending $\infty$ to the pole. This map is [onto](results/surjective.md).

## Description

The [Luzin set](results/luzin.md) $j(L)$ indexes an uncountable family of disjoint [circle fibres](results/circles.md). All [other fibres](results/singletons.md) are singletons. No countable set meets every circle, so $X$ has [no countable dispersion set](has-countable-dispersion-set.md).

This is a [compact](compact.md) [Hausdorff](t2.md) space which is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md). It is both [hereditarily separable](hereditarily-separable.md) and [hereditarily Lindelöf](hereditarily-lindelof.md). It is [perfectly normal](perfectly-normal.md) but [nonmetrizable](metrizable.md), with [weight](results/weight.md) and [network weight](results/network.md) equal to the continuum.
