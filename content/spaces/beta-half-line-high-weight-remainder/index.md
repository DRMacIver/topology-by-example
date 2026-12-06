---
name: Stone–Čech remainder of $[0, \infty) \times [0, 1]^{2^{\mathfrak{c}}}$
aliases: ['High-weight connected Stone–Čech remainder']
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.BetaHalfLineHighWeightRemainder.nontrivial
lean:
  type: TopologyByExample.BetaHalfLineHighWeightRemainder.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
forms:
  subject: the Stone–Čech remainder of $[0, \infty) \times [0, 1]^{2^{\mathfrak{c}}}$
---
## Definition

Let $Y = [0, \infty) \times [0, 1]^{\mathcal{P}(\mathbb{R})}$ with the product topology, where $[0, \infty)$ carries the Euclidean topology and $[0, 1]^{\mathcal{P}(\mathbb{R})}$ is the [Tychonoff cube of weight $2^{\mathfrak{c}}$](../tychonoff-cube-two-to-c/index.md). Because $Y$ is locally compact and Hausdorff, its canonical image inside its Stone–Čech compactification $\beta Y$ is open. The **Stone–Čech remainder of $[0, \infty) \times [0, 1]^{2^{\mathfrak{c}}}$** is the closed complement $X = \beta Y \setminus Y$ equipped with the subspace topology.

## Description

The remainder $X = \beta Y \setminus Y$ is a [compact](compact.md), [Hausdorff](t2.md), [connected](connected.md) [F-space](f-space.md) that does [not satisfy the countable chain condition](countable-chain-condition.md) and has [weight exceeding $\mathfrak{c}$](weight-at-most-c.md).
