---
name: Jones chain of Vaughan's space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.VaughanChain.not_completelyRegularSpace)"}
lean:
  type: TopologyByExample.VaughanChain
  module: TopologyByExample.Spaces.CountablyCompactChains
references:
  - {source: vaughan-1979, locator: "p. 342, Remark", note: "the remark, without proof, that a construction of F. B. Jones applied to Vaughan's space gives a countably compact, first countable Hausdorff space that is not completely regular"}
forms:
  subject: the Jones chain of Vaughan's space
---
## Definition

Let $V$ be [Vaughan's space](../vaughan-space/index.md), and let $H$ and $K$ be the disjoint sets of points outside the columns of $V$ that are described there. They are [closed](../vaughan-space/results/h-and-k-closed.md). The space is the [Jones chain](../../glossary/jones-chain.md) $J(V,H,K)$. It consists of copies of $V$ indexed by the integers and of two ends $-\infty$ and $+\infty$. Consecutive copies are glued alternately along $H$ and along $K$.

## Description

The space is $T_1$ and [regular](regular.md), [first countable](first-countable.md) and [sequentially compact](sequentially-compact.md). It is [not functionally Hausdorff](functionally-hausdorff.md) and [not completely regular](completely-regular.md), because [any open sets that contain $H$ and $K$ have closures that meet](results/closures-meet.md), and so every continuous real function takes the same value at the two ends.

For the same reason it is [not totally separated](totally-separated.md), although it is [totally disconnected](totally-disconnected.md). It is [not separable](separable.md).

The [upper half of the chain](../half-vaughan-chain/index.md) is totally separated and not completely regular.
