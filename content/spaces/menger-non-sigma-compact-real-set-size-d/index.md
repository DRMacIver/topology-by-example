---
name: "A Menger set of reals of size $\\mathfrak{d}$ that is not $\\sigma$-compact"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.SatSEMengerSet.MengerSetSpace"
  module: TopologyByExample.Spaces.MengerNonSigmaCompactRealSet
forms:
  subject: a Menger set of reals of size $\mathfrak{d}$ that is not $\sigma$-compact
---
## Definition

Let $A \subseteq \mathbb{R}$ be a set of cardinality equal to the
[dominating number](../../theorems/bounding-dominating-splitting-numbers.md) $\mathfrak{d}$ that is
[Menger](../../properties/menger.md) but not [$\sigma$-compact](../../properties/sigma-compact.md), with the
topology it inherits from the real line. Such sets exist in ZFC, by the theorem on
[Menger sets of reals that are not Hurewicz](../../theorems/menger-not-hurewicz-real-example.md); the space is
any one of them.

## Description

Being a subspace of the real line, the space is [metrizable](metrizable.md) and second countable, hence Lindelöf, and has [cardinality at most the continuum](cardinality-at-most-c.md). It is [Menger](menger.md) but [not $\sigma$-compact](sigma-compact.md), which for a metrizable space excludes the stronger strategic form of the Menger property, since
[a regular strategically Menger space in which every closed set is a $G_\delta$ set is $\sigma$-compact](../../theorems/regular-gdelta-space-strategically-menger-implies-sigma-compact.md).
In particular the space is not $\sigma$-relatively compact, so Menger's property is not
witnessed by any strategy that remembers only the latest cover.
