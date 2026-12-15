---
name: Homeomorphisms extend to cocountable copies
kind: general
concerns:
  operators: [cocountable-copies]
status: lean
lean: TopologyByExample.CocountableCopies.congr
---
## Statement

Each homeomorphism $X\to Y$ induces a homeomorphism of the corresponding
spaces of [cocountable copies](../operators/cocountable-copies.md).

## Proof

Apply the homeomorphism on each copy, keeping the index fixed. This
preserves open traces, corresponding points and the set of exceptional
indices in both directions. $\blacksquare$
