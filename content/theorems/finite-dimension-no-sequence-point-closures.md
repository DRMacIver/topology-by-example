---
name: 'Compact point closures without nontrivial convergent sequences in finite dimension'
kind: implication
hypotheses: [countably-metacompact, finite-dimensional, '~has-nontrivial-convergent-sequence']
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.CompactPointClosures.of_noSequence
---
## Statement

A [finite-dimensional](../properties/finite-dimensional.md)
[countably metacompact](../properties/countably-metacompact.md)
space with no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
has [compact point closures](../properties/compact-point-closures.md).

## Proof

Countable metacompactness and the sequence hypothesis give a
[closed class of indistinguishable points in every singleton closure](countably-metacompact-closed-classes.md).
[Finite dimension then gives compactness](finite-dimension-minimal-classes-compact-point-closures.md)
of each of those closures. $\blacksquare$
