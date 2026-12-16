---
name: Stone–Čech remainder of $[0, \infty)$ with two points identified
aliases: ['Quotient of $\beta[0, \infty) \setminus [0, \infty)$ identifying two points']
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.BetaHalfLineIdentifiedPair.nontrivial
lean:
  type: TopologyByExample.BetaHalfLineIdentifiedPair.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
forms:
  subject: the quotient of $\beta[0, \infty) \setminus [0, \infty)$ identifying two points
---
## Definition

Embed $\beta\mathbb{N}$ into the [Stone–Čech remainder of $[0, \infty)$](../beta-half-line-remainder/index.md) $R = \beta[0, \infty) \setminus [0, \infty)$ via the closed $C^*$-embedded discrete set $\mathbb{N} \subseteq [0, \infty)$ (or disjoint translates thereof), and fix two distinct non-principal points $p, q \in R$ coming from disjoint residue classes. Let $\sim$ be the equivalence relation on $R$ whose sole nontrivial equivalence class is $\{p, q\}$. The **quotient of $\beta[0, \infty) \setminus [0, \infty)$ identifying two points** is the quotient space $X = R / {\sim}$ equipped with the quotient topology.

## Description

The quotient $X = R / {\sim}$ is [compact](compact.md), [Hausdorff](t2.md), and [connected](connected.md), has [weight at most continuum](weight-at-most-c.md), [contains a copy of $\beta\mathbb{N}$](contains-beta-nat.md), and does [not satisfy the countable chain condition](countable-chain-condition.md). It [has no nontrivial convergent sequences](has-nontrivial-convergent-sequence.md), yet identifying $p$ and $q$ causes two disjoint cozero sets to meet in their closures at the identified point, so $X$ is [not an F-space](f-space.md).
