---
name: Countably branching fan
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchFan.Space
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
forms:
  subject: the countably branching fan
---
## Definition

Take all finite words in the alphabet $\mathbb N$, including the empty word,
and one further point $\infty$. A *branch* is a sequence of words, each
obtained from the preceding one by appending one letter.

Every word is isolated. A set containing $\infty$ is open precisely when it
contains a tail of every branch. This defines a topology since the intersection
of two tails of a branch contains a tail.

## Description

The fan is [countable](countable.md) and has
[just one non-isolated point](almost-discrete.md).
Each branch together with $\infty$ is compact. A branch chosen one letter
at a time shows that a certain $k$-cover has [no countable $k$-subcover](k-lindelof.md).
