---
name: 'The regular diagonal and coarser metrics'
order: 12
when: [small-columns]
status: lean
lean: TopologyByExample.FiniteTests.Data.submetric_criteria
---
## Statement

Suppose each test has countable range. The following are equivalent.

* Some countable set of tests distinguishes every two different tips.
* The space is [submetrizable](../../../properties/submetrizable.md).
* The space has a [regular $G_\delta$-diagonal](../../../properties/regular-gdelta-diagonal.md).

## Proof

*From the tests to a coarser metric.* Give the alphabet and one
extra symbol the discrete topology. Each selected test extends
continuously to the records by reading its answer, with the extra
symbol for a missing entry. At a tip the answer is fixed by
requiring that test.

For each $n$ add a discrete coordinate distinguishing every record
of height $n$ by its own label. Give all other points a common
different label. This map is continuous since every tip can require
height at least $n+1$. The countable product of these discrete
spaces is metrizable, and the combined map into it is a continuous
injection.

*From a coarser metric to the diagonal.* Use the
[metric diagonal criterion](../../../theorems/submetrizable-implies-regular-gdelta-diagonal.md).

*From the diagonal to the tests.* Apply the
[continuous function result](function-support.md) to the identity. $\blacksquare$
