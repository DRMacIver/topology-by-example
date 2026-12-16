---
name: Pol's compactum
aliases:
- weakly infinite-dimensional non-countable-dimensional compactum
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: "@Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)"
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: "not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance"
lean:
  type: TopologyByExample.PolCompactum
  module: TopologyByExample.Spaces.General.Bundle14
forms:
  subject: Pol's compactum
---
## Definition

Embed the compact ambient closure $K$ of the [Rubin-Schori-Walsh space](../rsw-space/index.md) $M$ into the Hilbert cube $[0, 1]^{\mathbb{N}}$, write the $F_{\sigma}$ remainder $K \setminus M = \bigcup_{m=0}^{\infty} F_m$ as an increasing union of compact sets with $F_0 = \emptyset$, and let $d_n(x) = \min(1, \operatorname{dist}(x, F_n))$. **Pol's compactum** is the image of $K$ in $[0, 1]^{\mathbb{N}} \times [0, 1]^{\mathbb{N}}$ under the continuous Lelek compactification map $x \mapsto ((d_n(x))_n, (d_n(x) x_n)_n)$.

## Description

This [compact](compact.md), [metrizable](metrizable.md) space is [weakly infinite-dimensional](weakly-infinite-dimensional.md) yet not [countable-dimensional](countable-dimensional.md), resolving Alexandroff's problem. Its remainder over the embedded copy of the Rubin-Schori-Walsh space is a countable union of finite-dimensional compacta, while every compact subset of the embedded copy is totally disconnected and hence zero-dimensional.
