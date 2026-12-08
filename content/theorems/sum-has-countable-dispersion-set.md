---
name: A disjoint sum has a countable dispersion set iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: has-countable-dispersion-set
status: lean
lean: TopologyByExample.PolishSpaces.sum_hasCountableDispersionSet_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md) if and only if both $X$ and $Y$ do.

## Proof

A subset of $X \sqcup Y$ is countable if and only if its intersections with $X$ and $Y$ are countable, and its complement is totally disconnected if and only if both summand complements are totally disconnected. $\blacksquare$
