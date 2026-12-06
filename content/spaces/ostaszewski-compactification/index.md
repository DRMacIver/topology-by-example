---
name: One-point compactification of Ostaszewski's space
aliases: ['Ostaszewski compactification']
construction: base
requires: [diamond]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffOstaszewski
references:
  - source: encyclopedia-general-topology
    locator: "pp. 166, 175"
forms:
  subject: the one-point compactification of Ostaszewski's space
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Construct Ostaszewski's space $O$ on $\omega_1$ by transfinite recursion along countable limit ordinals using a diamond guessing sequence so that each initial segment is open, every point has a countable neighbourhood basis of compact clopen sets, and every uncountable subset has a countable initial segment whose closure contains a tail of $\omega_1$. The **one-point compactification of Ostaszewski's space** is $O^* = O \cup \{\infty\}$.

## Description

The space $O^*$ is [compact](compact.md), [Hausdorff](t2.md), [scattered](scattered.md), [zero-dimensional](zero-dimensional.md), [completely normal](completely-normal.md), [hereditarily separable](hereditarily-separable.md), [sequentially compact](sequentially-compact.md), and of [cardinality at most continuum](cardinality-at-most-c.md) and [weight at most continuum](weight-at-most-c.md). Because it is hereditarily separable, it has [countable tightness](countable-tightness.md), yet it is [not sequential](sequential.md) because $O$ is sequentially closed and non-compact in $O^*$.
