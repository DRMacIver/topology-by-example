---
name: 'The compact curve test from countable fan tightness'
kind: general
concerns:
  properties: [pseudoradial, unique-sequential-limits, countable-fan-tightness, dim-at-most-one]
status: lean
lean: TopologyByExample.FanTightness.curves
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) with
[unique sequential limits](../properties/unique-sequential-limits.md),
[countable fan tightness](../properties/countable-fan-tightness.md)
and [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ is aspherical, its fundamental groups and integral homology
groups are torsion-free, and $H_j(X;\mathbb Z)=0$ for $j\ge 2$.

## Proof

Take any continuous map $f:A\to X$ with $A$ compact metrizable.
The relation $f(a)=f(b)$ is closed in $A\times A$. Indeed, a
converging sequence of pairs in the relation must still have equal
images at its limit by uniqueness of sequential limits. The quotient
of $A$ by this relation is therefore compact Hausdorff.

The induced injection of the quotient into $X$ is closed. A closed
subset of the quotient pulls back to a closed subset of $A$, whose
image under $f$ is [closed in $X$](pseudoradial-fan-tightness-closed-map.md).
The quotient thus embeds as a closed subspace, which has dimension at
most one by extending finite open covers across the open complement.
This factorisation gives the
[compact curve test](compact-curve-test-homotopy.md). $\blacksquare$
