---
name: Alexandroff duplicates and cardinality at most $2^{\mathfrak c}$
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.AlexandroffDuplicate.lePowerContinuum_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does.

## Proof

The underlying set is two copies of $X$. When $X$ is infinite,
$2\cdot|X|=|X|$, and when $X$ is finite both cardinalities are finite. $\blacksquare$
