---
name: Alternating group labels on an incidence ray
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.StageAlternating.nonempty}
lean:
  type: TopologyByExample.StageAlternating.Space
  module: TopologyByExample.Spaces.StageAlternating
forms:
  subject: the space of alternating group labels on an incidence ray
---
## Definition

Use the [incidence ray construction](../stage-shift-labels/index.md)
with $G=A_5$, the group of even permutations of five letters.
Fix an injection $d:G\to\mathbb N$. At height $n$, the nonempty
partial labelling of $\{0,\ldots,n\}$ must satisfy
$a^{-1}b\in\{1\}\cup\{g:d(g)\le n\}$ for any two labels $a,b$.
Use the same subspace topology and quotient by simultaneous left
translation.

## Description

The space is [locally finite](locally-finite.md) and
[metacompact](metacompact.md). The
[fundamental group](results/fundamental-group.md) is $A_5$,
so there is [torsion](torsion-free-fundamental-group.md)
despite [trivial first homology](trivial-first-homology.md).
