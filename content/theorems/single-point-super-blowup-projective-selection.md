---
name: Projective covering properties of the double-power-continuum single-point indiscrete blow-up
kind: transfer
operator: single-point-super-blowup
clauses:
  - [~result.projectively-sigma-compact, arg1.projectively-sigma-compact]
  - [~arg1.projectively-sigma-compact, result.projectively-sigma-compact]
  - [~result.projectively-menger, arg1.projectively-menger]
  - [~arg1.projectively-menger, result.projectively-menger]
  - [~result.projectively-hurewicz, arg1.projectively-hurewicz]
  - [~arg1.projectively-hurewicz, result.projectively-hurewicz]
  - [~result.projectively-rothberger, arg1.projectively-rothberger]
  - [~arg1.projectively-rothberger, result.projectively-rothberger]
  - [~result.projectively-gamma, arg1.projectively-gamma]
  - [~arg1.projectively-gamma, result.projectively-gamma]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.Projectively.singlePointBy_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.singlePointBy_iff.mpr h,
  fun h ↦ TopologyByExample.Projectively.singlePointBy_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.singlePointBy_iff.mpr h,
  fun h ↦ TopologyByExample.Projectively.singlePointBy_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.singlePointBy_iff.mpr h,
  fun h ↦ TopologyByExample.Projectively.singlePointBy_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.singlePointBy_iff.mpr h,
  fun h ↦ TopologyByExample.Projectively.singlePointBy_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.singlePointBy_iff.mpr h⟩
status: lean
lean: TopologyByExample.Projectively.singlePointBy_iff
---
## Statement

A space $X$ and its [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md)
agree on each of the [five projective covering properties](projective-selection-continuous-images.md).

## Proof

The projection induces the topology of the blow-up and is surjective.
Thus the [inducing surjection theorem](projective-selection-inducing-surjections.md)
applies. $\blacksquare$
