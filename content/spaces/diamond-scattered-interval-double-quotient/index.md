---
name: Diamond scattered interval double-fibre quotient
aliases: []
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond
  module: TopologyByExample.Spaces.DiamondScatteredInterval
forms:
  subject: the diamond scattered interval double-fibre quotient
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Let $X$ be the locally compact, Hausdorff, zero-dimensional, perfectly normal, scattered space over $[0, 1]$ with continuous projection $\pi : X \to [0, 1]$ constructed as in the definition of the [diamond scattered interval single-fibre quotient](../diamond-scattered-interval-quotient/index.md), whose disjoint closed endpoint fibres $A = \pi^{-1}(\{0\})$ and $B = \pi^{-1}(\{1\})$ are nonempty and cannot be separated by any clopen subset of $X$.

The **diamond scattered interval double-fibre quotient** is the quotient space $Y' = X / \{A, B\}$ obtained by identifying $A$ to a single point $p_A$ and $B$ to a distinct single point $p_B$, while leaving $X \setminus (A \cup B)$ untouched, with quotient map $q' : X \to Y'$.

## Description

The diamond scattered interval double-fibre quotient is [Hausdorff](t2.md), [perfectly normal](perfectly-normal.md), and [scattered](scattered.md), while it is [not totally separated](totally-separated.md). Being perfectly normal and Hausdorff, it is completely normal, normal, completely regular, regular, Urysohn, functionally Hausdorff, T₁, T₀, and countably metacompact. Being scattered and T₁, it is totally disconnected and totally path disconnected; being nontrivial and totally disconnected, it is not connected, path connected, injectively path connected, biconnected, strongly connected, or possessing a dispersion point. Because it is Hausdorff and not totally separated, it is not zero-dimensional, hence neither discrete nor metrizable (and not completely metrizable); being totally disconnected and not discrete, it is not locally connected, locally path connected, or locally injectively path connected.
