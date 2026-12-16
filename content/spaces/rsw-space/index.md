---
name: Rubin-Schori-Walsh space
aliases:
- totally disconnected strongly infinite-dimensional Polish space
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: "@Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)"
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: "not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance"
lean:
  type: TopologyByExample.RSWSpace
  module: TopologyByExample.Spaces.General.Bundle14
forms:
  subject: the Rubin-Schori-Walsh space
---
## Definition

Inside the compact metrizable product $Y = [0, 1]^{\mathbb{N}} \times C \times S$, where $C = 2^{\mathbb{N} \times \mathbb{N} \times 2}$ is a Cantor coding space and $S = \{0\} \cup \{1/(j+1) : j \in \mathbb{N}\}$ is a convergent sequence, let $C_{\mathrm{good}} \subseteq C$ be the closed set of codes defining disjoint open cross-sections separating opposite faces of $[0, 1]^{\mathbb{N}}$. Over each $c \in C_{\mathrm{good}}$, select the lexicographically least point of the nonempty separator intersection at level $s = 0$, and adjoin a countable discrete sequence of isolated seed points at levels $s = 1/(j+1)$ accumulating densely on every opposite face over $C$.

## Description

This non-compact, [completely metrizable](completely-metrizable.md), [separable](separable.md) space is [totally separated](totally-separated.md) (hence totally disconnected and punctiform) yet not [weakly infinite-dimensional](weakly-infinite-dimensional.md). It demonstrates that total disconnectedness imposes no dimension bound on non-$\sigma$-compact Polish spaces.
