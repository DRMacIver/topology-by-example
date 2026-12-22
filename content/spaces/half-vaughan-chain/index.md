---
name: Upper half of the Jones chain of Vaughan's space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.HalfVaughanChain.not_completelyRegularSpace)"}
lean:
  type: TopologyByExample.HalfVaughanChain
  module: TopologyByExample.Spaces.CountablyCompactChains
references:
  - {source: vaughan-1979, locator: "p. 342, Remark", note: "the remark, without proof, that a construction of F. B. Jones applied to Vaughan's space gives a countably compact, first countable Hausdorff space that is not completely regular"}
forms:
  subject: the upper half of the Jones chain of Vaughan's space
---
## Definition

Let $V$ be [Vaughan's space](../vaughan-space/index.md), and let $H$ and $K$ be the disjoint sets of points outside the columns of $V$ that are described there. They are [closed](../vaughan-space/results/h-and-k-closed.md). The space is the upper half $J_+(V,H,K)$ of the [Jones chain](../../glossary/jones-chain.md) of $V$. It consists of copies of $V$ indexed by the natural numbers and of one end $+\infty$. Consecutive copies are glued alternately along $H$ and along $K$.

## Description

The space is a closed subspace of the [whole chain](../vaughan-chain/index.md). So it is $T_1$ and [regular](regular.md), [first countable](first-countable.md) and [sequentially compact](sequentially-compact.md). It is [totally separated](totally-separated.md) and [not completely regular](completely-regular.md): the end $+\infty$ and the copy of $H$ in level $0$ are not separated by a continuous real function. It is [not separable](separable.md).
