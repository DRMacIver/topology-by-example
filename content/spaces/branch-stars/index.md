---
name: Branches with a common apex
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchStars.Space
  module: TopologyByExample.Spaces.BranchStars
forms:
  subject: the space of branches with a common apex
---
## Definition

Take an apex $a$ and, on each branch $i\in\mathcal P(\mathcal P(\mathbb N))$,
points $d_{i,n}$ and $p_{i,n}$ for $n\in\mathbb N$, all distinct.
The points $d_{i,n}$ are isolated. The least neighbourhood of $p_{i,n}$ is

$$B_{i,n}=\{p_{i,m},d_{i,m}:m\le n\}.$$

The neighbourhood base at $a$ consists of the sets

$$V_n=\{a\}\cup\{d_{i,m}:m\ge n,\ i\in\mathcal P(\mathcal P(\mathbb N))\}.$$

## Description

The basic neighbourhoods on a single branch exhaust that branch as
the level increases. This gives [star-compactness](star-compact.md).
At any fixed level the basic sets on the branches all miss some
neighbourhood of the apex, giving a
[σ-locally finite base](sigma-locally-finite-base.md).
Every neighbourhood of the apex nevertheless contains an entire
level of isolated points, so the space is
[not locally ccc](locally-ccc.md).
