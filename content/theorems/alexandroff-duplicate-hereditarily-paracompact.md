---
name: Alexandroff duplicates preserve hereditary paracompactness
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~arg1.hereditarily-paracompact, result.hereditarily-paracompact]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.hereditaryParacompact
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
of a [hereditarily paracompact](../properties/hereditarily-paracompact.md)
space is hereditarily paracompact.

## Proof

The inner copy is a retract and all outer points are isolated.
Apply the [retraction criterion](hereditarily-paracompact-retract-isolated-complement.md). $\blacksquare$
