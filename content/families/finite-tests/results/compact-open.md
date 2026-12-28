---
name: 'The compact-open group criterion'
order: 17
status: lean
lean: TopologyByExample.FiniteTests.Data.compact_open
---
## Statement

The [compact-open topology on the homeomorphism group](../../../properties/compact-open-homeo-group.md)
is a group topology if and only if $I$ is uncountable.

## Proof

*Sufficiency.* When $I$ is uncountable the space is
[anticompact](../values/anticompact.md). Apply the
[scattered anticompact criterion](../../../theorems/scattered-anticompact-implies-compact-open-homeo-group.md).

*Necessity.* For countable $I$ the space is
[metrizable](countability.md). A metrizable space with
[dense isolated points](../values/dense-isolated.md) and such a
group topology is [compact or discrete](../../../theorems/dense-isolated-metrizable-compact-open-homeo-group.md).
The [empty records](../values/not-pseudocompact.md) rule out
compactness and the [tips](../values/not-discrete.md) rule out
discreteness. $\blacksquare$
