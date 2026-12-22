---
name: "Split-ultrafilter dispersion fan"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.SplitFan.instNonempty
lean:
  type: TopologyByExample.SplitFan.X
  module: TopologyByExample.Spaces.SplitFan
forms:
  subject: the split-ultrafilter dispersion fan
---
## Definition

At each point of $\mathbb{Q} \times \mathbb{N}^{\mathbb{N}}$, place a copy of the split ultrafilter space (two copies of $\beta\mathbb{N}$ sharing $\mathbb{N}$). Refine the product topology by allowing countably many copies to be removed from any neighbourhood, and adjoin a single apex point whose neighbourhoods contain all but countably many copies.

## Description

The space is [T₁](t1.md), [strongly connected](strongly-connected.md), [has a dispersion point](has-dispersion-point.md), and is [sequentially discrete](sequentially-discrete.md), yet is [not of second category](second-category.md) and [not coherent](coherent.md).
