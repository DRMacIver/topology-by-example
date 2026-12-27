---
name: Projective covering properties of the private extension
kind: transfer
operator: private-extension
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
  ⟨fun h ↦ TopologyByExample.Projectively.private_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.private_iff.mpr h,
  fun h ↦ TopologyByExample.Projectively.private_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.private_iff.mpr h,
  fun h ↦ TopologyByExample.Projectively.private_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.private_iff.mpr h,
  fun h ↦ TopologyByExample.Projectively.private_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.private_iff.mpr h,
  fun h ↦ TopologyByExample.Projectively.private_iff.mp h,
  fun h ↦ TopologyByExample.Projectively.private_iff.mpr h⟩
status: lean
lean: TopologyByExample.Projectively.private_iff
---
## Statement

A space $X$ and its [private extension](../operators/private-extension.md)
agree on each of the [five projective covering properties](projective-selection-continuous-images.md).

## Proof

The projection onto $X$ is a continuous surjection. In the other
direction let $f:P(X)\to Y$ be a continuous map to a separable metrizable
space. Every neighbourhood of $x$ contains both its leaves. As $Y$ is
$T_1$, these leaves must have the same value under $f$ as $x$. Thus
the restriction of $f$ to $X$ has the same image as $f$. $\blacksquare$
