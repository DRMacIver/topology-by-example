---
name: The Fortissimo space with doubled limit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubledFortissimo.Space
  module: TopologyByExample.Spaces.DoubledFortissimo
forms:
  subject: the Fortissimo space with doubled limit
---
## Definition

Add two points $p$ and $q$ to the discrete set $\mathbb R$. A set
containing either of these points is open precisely when it contains
all but countably many reals. Every subset of $\mathbb R$ is open.
Equivalently, identify corresponding isolated points of two copies
of the [Fortissimo space](../fortissimo-uncountable/index.md) on
$\mathbb R$ and give the result the quotient topology.

## Description

[Countable sets are closed](countable-sets-closed.md), and any open
cover has a [locally finite open refinement](paracompact.md).
Yet [no regular open set distinguishes the two added points](semi-hausdorff.md).
