---
name: Alexandroff duplicates and cardinality equal to $\mathfrak c$
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: cardinality-c
status: lean
lean: TopologyByExample.AlexandroffDuplicate.eqContinuum_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$
has [cardinality equal to $\mathfrak c$](../properties/cardinality-c.md) if and only if $X$ does.

## Proof

The underlying set is two copies of $X$. When $X$ is infinite,
$2\cdot|X|=|X|$, and when $X$ is finite both cardinalities are finite. $\blacksquare$
