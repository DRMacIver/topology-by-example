---
name: Stone–Čech compactification of discrete $2^{\mathfrak c}$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.StoneCechNaturals.large_nontrivial}
lean:
  type: Ultrafilter (Set ℝ)
  module: TopologyByExample.Spaces.CompactHausdorff.Bundle13
forms:
  subject: the Stone–Čech compactification of discrete $2^{\mathfrak c}$
---
## Definition

Let $D=\mathcal P(\mathbb R)$ have the discrete topology. Its Stone–Čech compactification $\beta D$ consists of the ultrafilters on $D$, with basic open sets $\widehat A=\{u:A\in u\}$ for $A\subseteq D$. These sets are clopen since the complement of $\widehat A$ is $\widehat{D\setminus A}$.

## Description

This [compact](compact.md) [Hausdorff](t2.md) space is [extremally disconnected](extremally-disconnected.md). Its principal ultrafilters form a dense set that every dense set must contain. Thus its [density exceeds the continuum](density-at-most-c.md).
