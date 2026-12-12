---
name: Kulesza's space
aliases: ["Kulesza's zero-dimensional metrizable non-orderable space"]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.kuleszaSpace_not_weaklyLocallyCompact)"}
lean:
  type: TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace
  module: TopologyByExample.Spaces.OpenProblemFrontierSpaces
forms:
  subject: Kulesza's space
---
## Definition

The subspace of the countable power $\omega_1^{\mathbb{N}}$ (with $\omega_1$ carrying the order topology) consisting of sequences whose first coordinate is not a limit ordinal and which have at most one limit-ordinal coordinate $k$, whose value $\alpha$ is coded by the next coordinate $\alpha + k$ and followed by a tail shifted by $k$ from the limit ordinals.

## Description

Kulesza's space is metrizable and zero-dimensional (it has a basis of clopen sets), yet it is not strongly zero-dimensional ($\operatorname{Ind} > 0$) and therefore cannot be linearly ordered.
