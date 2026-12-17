---
name: Stone–Čech remainder of $[0, \infty)$
aliases: ['Growth of the half-line', '$\mathbb{H}^*$']
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.BetaHalfLineRemainder.nonempty_space
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.BetaHalfLineRemainder.nontrivial
lean:
  type: TopologyByExample.BetaHalfLineRemainder.Space
  module: TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
forms:
  subject: the Stone–Čech remainder of $[0, \infty)$
---
## Definition

Let $H = [0, \infty)$ be the closed real half-line with the Euclidean subspace topology, and let $\beta H$ be its Stone–Čech compactification. Because $H$ is locally compact and Hausdorff, its canonical image inside $\beta H$ is open. The **Stone–Čech remainder of $[0, \infty)$** is the closed complement $X = \beta H \setminus H$, equipped with the subspace topology from $\beta H$.

## Description

The Stone–Čech remainder $\beta[0, \infty) \setminus [0, \infty)$ is a [compact](compact.md), [Hausdorff](t2.md), [connected](connected.md) [F-space](f-space.md) of [weight at most continuum](weight-at-most-c.md) that does [not satisfy the countable chain condition](countable-chain-condition.md). Being an infinite compact Hausdorff F-space, it contains a copy of $\beta\mathbb{N}$ and has no nontrivial convergent sequences.
