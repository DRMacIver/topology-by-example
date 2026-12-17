---
name: Hernández-Gutiérrez–Hrušák–van Mill non-Polish CDH metric space
aliases: [ZFC non-completely-metrizable CDH metric space]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.OpenProblemLiteratureSpaces.fitzpatrickZhou_not_completelyMetrizable)"}
lean:
  type: TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric
  module: TopologyByExample.Spaces.OpenProblemLiteratureSpaces
forms:
  subject: the Hernández-Gutiérrez–Hrušák–van Mill non-Polish CDH metric space
---
## Definition

An uncountable tail-invariant $\lambda$-set constructed in ZFC as a subspace of the Cantor set (or Baire space) in which every countable subset is $G_\delta$ and every two countable dense subsets can be matched by a back-and-forth fusion of autohomeomorphisms.

## Description

This ZFC construction is separable, metrizable, and countable dense homogeneous, yet it is not completely metrizable (not Polish).
