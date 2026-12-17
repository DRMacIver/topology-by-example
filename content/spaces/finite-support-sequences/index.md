---
name: Eventually-zero real sequences
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteSupportSequences
  module: TopologyByExample.Spaces.FiniteSupportSequences
forms:
  subject: the space of eventually-zero real sequences
---
## Definition

The space of **eventually-zero real sequences** is the linear subspace $E$ of $\mathbb{R}^{\mathbb{N}}$ consisting of all sequences $(x_n)_{n \in \mathbb{N}}$ for which $x_n = 0$ for all sufficiently large $n$, endowed with the subspace topology inherited from the product $\mathbb{R}^{\mathbb{N}}$.

## Description

The space is [metrizable](metrizable.md), [injectively path connected](injectively-path-connected.md) and
[locally injectively path connected](locally-injectively-path-connected.md). It is also
[σ-compact](sigma-compact.md), but
[meagre in itself](second-category.md). Since it is nonempty, the
[Baire category implication](../../theorems/baire-nonempty-implies-second-category.md)
shows that it is not a Baire space. It therefore admits no compatible complete metric,
since [completely metrizable spaces are Baire](../../theorems/completely-metrizable-implies-baire.md).
