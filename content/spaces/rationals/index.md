---
name: Rational numbers
aliases: [the rationals, ℚ]
cross_ids:
  steen-seebach: [30, 58, 59]
  pi-base: S000027
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: ℚ
  module: Mathlib.Topology.Instances.Rat
references:
  - {source: steen-seebach-2e, locator: "Example 30"}
  - {source: engelking, locator: "Exercise 6.2.A(d), p. 370", note: "Sierpiński's theorem: every countable metrizable space without isolated points is homeomorphic to the rationals"}
forms:
  subject: the rational numbers
---
## Definition

The space is the set $\mathbb{Q}$ of rational numbers with the subspace topology
of the Euclidean line, which is the topology of the metric
$d(p, q) = |p - q|$.

## Description

The rationals are [metrizable](metrizable.md) and [countable](countable.md). They
are therefore separable, Lindelöf and σ-compact, since
[countable spaces are separable](../../theorems/countable-implies-separable.md),
[countable spaces are Lindelöf](../../theorems/countable-implies-lindelof.md) and
[countable spaces are σ-compact](../../theorems/countable-implies-sigma-compact.md).
They are [not weakly locally compact](weakly-locally-compact.md), so they are not
compact, since
[compact spaces are weakly locally compact](../../theorems/compact-implies-weakly-locally-compact.md).
So a σ-compact metrizable space need not be weakly locally compact.

By a theorem of Sierpiński, every countable metrizable space without isolated points
is homeomorphic to $\mathbb{Q}$. Two examples are the integers with the topology whose
base is the arithmetic progressions $a + k\mathbb{Z}$ with $k \neq 0$, and the integers
with the $p$-adic metric $d(m, n) = p^{-v}$, where $p$ is a prime and $p^v$ is the
largest power of $p$ dividing $m - n \neq 0$. In both, every nonempty open set is
infinite. The first is metrizable since
[regular second countable Hausdorff spaces are metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md):
there are countably many progressions; two progressions $a + k\mathbb{Z}$ and
$b + k\mathbb{Z}$ with $k$ not dividing $b - a$ are disjoint; and each progression is
closed, its complement being the union of the other cosets of $k\mathbb{Z}$, so the
space has a base of sets that are open and closed and is regular. So both spaces are
homeomorphic to the rationals.
