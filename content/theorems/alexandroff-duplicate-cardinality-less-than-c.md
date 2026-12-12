---
name: Alexandroff duplicates and cardinality less than $\mathfrak c$
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.AlexandroffDuplicate.ltContinuum_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$
has [cardinality less than $\mathfrak c$](../properties/cardinality-less-than-c.md) if and only if $X$ does.

## Proof

The underlying set is two copies of $X$. When $X$ is infinite,
$2\cdot|X|=|X|$, and when $X$ is finite both cardinalities are finite. $\blacksquare$
