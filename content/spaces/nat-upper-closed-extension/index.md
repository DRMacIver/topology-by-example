---
name: Closed extension of the upper-set natural numbers
construction:
  operator: closed-extension
  args: [nat-upper-alexandrov]
lean:
  type: "TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace"
  module: TopologyByExample.Spaces.DomainTheoryFrontierSpaces
forms:
  subject: the closed extension of the upper-set natural numbers
---
## Definition

The [closed extension](../../operators/closed-extension.md) of the
[upper-set topology on the natural numbers](../nat-upper-alexandrov/index.md), adjoining an open
dense top point $\top$ above the chain $\mathbb{N}$.

## Description

Adjoining an open dense top point preserves Alexandrov discreteness, Noetherianity and
countability, makes the space Baire, and keeps it a non-$d$-space because $\mathbb{N}$ already
fails to be complete in the closed subspace. Unlike the upper-set natural numbers themselves, the
singleton $\{\top\}$ is open yet not Scott-open (since $\top$ is the supremum of $\mathbb{N}$),
so the space is [not a Scott topology](scott.md).
