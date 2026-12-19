---
name: Rational sheets over the Polish biconnected space
construction: base
requires: [vidnyanszky-coanalytic-induction]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LiphamRationalSheets.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction
  module: TopologyByExample.Spaces.LiphamCategoryModels
forms:
  subject: the space of rational sheets over the Polish biconnected space
---
## Definition

Assume [Vidnyánszky's coanalytic induction principle](../../axioms/vidnyanszky-coanalytic-induction.md).
Let $M$ be the [Polish biconnected space](../polish-biconnected-vl/index.md)
with its specified complete metric and let $K$ be its closed discrete set of
marks. Put $r(x)=d(x,K)$ and $S=\{-1\}\cup\{\exp(q):q\in\mathbb Q\}$.
Take the following subspace of $M\times\mathbb R$.
$$
Y=\{(x,sr(x)):x\in M,\ s\in S\}.
$$
The graph of each $sr$ is called a *sheet*. The sheets agree over $K$
and are pairwise disjoint elsewhere.

## Description

This [separable](separable.md) [metrizable](metrizable.md) space is
[biconnected](biconnected.md) and has [no dispersion point](has-dispersion-point.md).
Its positive and negative parts have different category, which prevents
[homogeneity](homogeneous.md).
