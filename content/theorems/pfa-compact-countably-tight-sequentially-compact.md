---
name: 'Sequential compactness from countable tightness under PFA'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.seqCompact_of_pfa
concerns:
  properties: [compact, t2, countable-tightness, sequentially-compact]
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Every
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space of [countable tightness](../properties/countable-tightness.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

By [Balogh’s theorem](pfa-compact-countably-tight-sequential.md) the
space is sequential. It is also countably compact, so
[every sequence has a convergent subsequence](sequential-countably-compact-implies-sequentially-compact.md). $\blacksquare$
