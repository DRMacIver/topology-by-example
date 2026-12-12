---
name: Sobriety passes from an Alexandroff duplicate to its base
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.sober, arg1.sober]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.reflectSoberSpace
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$
is [sober](../properties/sober.md), then $X$ is sober.

## Proof

The outer points are isolated, so the inner copy of $X$ is closed.
Each irreducible closed subset of this copy is also irreducible and
closed in the duplicate. Its unique generic point lies in the subset,
so it is also the unique generic point in the inner copy. $\blacksquare$
