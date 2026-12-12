---
name: Uniqueness of sequential limits and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: unique-sequential-limits
status: lean
lean: TopologyByExample.AlexandroffDuplicate.uniqueSequentialLimitsSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has
[unique sequential limits](../properties/unique-sequential-limits.md) if and only if
$X$ has unique sequential limits.

## Proof

Uniqueness passes to the inner copy. Conversely, a sequence converging to an outer
point is eventually constant there and has no other limit because the singleton is
clopen. Two different inner limits would project to two different limits in $X$.
$\blacksquare$
