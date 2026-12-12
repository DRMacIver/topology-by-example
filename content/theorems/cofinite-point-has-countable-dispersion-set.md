---
name: Countable dispersion sets and cofinite-point extensions
kind: transfer
operator: cofinite-point
rule: iff-all
property: has-countable-dispersion-set
status: lean
lean: TopologyByExample.CofinitePoint.dispersion_transfer
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ has [a countable dispersion set](../properties/has-countable-dispersion-set.md) if and only if $X$ has a countable dispersion set.

## Proof

Intersect a countable dispersion set with the old space. Its complement there is a subspace of a totally disconnected space, hence totally disconnected. Conversely, adjoining the new point to a countable dispersion set in $X$ leaves exactly the same totally disconnected complement. $\blacksquare$
