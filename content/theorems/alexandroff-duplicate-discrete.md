---
name: Discreteness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: discrete
status: lean
lean: TopologyByExample.AlexandroffDuplicate.discreteTopology_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[discrete](../properties/discrete.md) if and only if $X$ is discrete.

## Proof

The inner copy inherits discreteness. Conversely, if $X$ is discrete, then each inner
singleton $B(\{x\},\{x\})$ is open and outer singletons are open by definition.
$\blacksquare$
