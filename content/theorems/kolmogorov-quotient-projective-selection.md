---
name: The Kolmogorov quotient preserves and reflects projective covering properties
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~result.projectively-sigma-compact, arg1.projectively-sigma-compact]
  - [~arg1.projectively-sigma-compact, result.projectively-sigma-compact]
  - [~result.projectively-menger, arg1.projectively-menger]
  - [~arg1.projectively-menger, result.projectively-menger]
  - [~result.projectively-rothberger, arg1.projectively-rothberger]
  - [~arg1.projectively-rothberger, result.projectively-rothberger]
  - [~result.projectively-hurewicz, arg1.projectively-hurewicz]
  - [~arg1.projectively-hurewicz, result.projectively-hurewicz]
  - [~result.projectively-gamma, arg1.projectively-gamma]
  - [~arg1.projectively-gamma, result.projectively-gamma]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.Projectively.quotient_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.quotient_iff.mpr h,
  fun h ↦ TopologyByExample.Projectively.quotient_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.quotient_iff.mpr h,
  fun h ↦ TopologyByExample.Projectively.quotient_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.quotient_iff.mpr h,
  fun h ↦ TopologyByExample.Projectively.quotient_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.quotient_iff.mpr h,
  fun h ↦ TopologyByExample.Projectively.quotient_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.quotient_iff.mpr h⟩
status: lean
lean: TopologyByExample.Projectively.quotient_iff
---
## Statement

A space and its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
agree on each of the [five projective covering properties](projective-selection-continuous-images.md).

## Proof

Every open set is a union of indistinguishability classes, so it is
the preimage of its open image in the quotient. Apply the
[inducing surjection theorem](projective-selection-inducing-surjections.md). $\blacksquare$
