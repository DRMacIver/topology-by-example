---
name: A sum has density at most continuum iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: density-at-most-c
lean_universe: shared
status: lean
lean: TopologyByExample.SmallDensity.sum
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ has [density at most continuum](../properties/density-at-most-c.md)
if and only if both $X$ and $Y$ do.

## Proof

*From the summands to the sum.* Choose dense subsets of $X$ and $Y$ of size at most
$\mathfrak c$. Their union in the sum has size at most $\mathfrak c$ and meets
every nonempty open set, since such a set has a nonempty open trace on at
least one summand.

*From the sum to the summands.* Each summand is open, so the trace of any
dense subset of the sum is dense in that summand. Taking traces preserves
the upper bound on size. $\blacksquare$
