---
name: When the compact partition number is $\aleph_1$
kind: general
concerns: {properties: [has-cofinite-topology, cardinality-aleph-one, totally-path-disconnected]}
status: lean
lean: TopologyByExample.CardinalCharacteristics.compactPartitionNumber_eq_aleph_one_iff
---
## Statement

The [compact partition number](compact-partition-number.md) is
$\aleph_1$ if and only if
[the unit interval admits a partition into $\aleph_1$ nonempty closed sets](../axioms/interval-aleph-one-closed-partition.md).

## Proof

Let $X$ have the cofinite topology and cardinality $\aleph_1$.
The compact partition number is uncountable, so the
[threshold for paths](cofinite-path-threshold.md) shows that it equals
$\aleph_1$ precisely when $X$ admits a nonconstant path.
A partition as in the statement
[gives such a path](interval-partition-cofinite-uncountable-implies-nonconstant-path.md).
Conversely, the nonempty fibres of any nonconstant path in $X$ give
a closed partition of the interval. There are at most $\aleph_1$
of them, and [countably many cannot suffice](countable-t1-implies-totally-path-disconnected.md).
$\blacksquare$
