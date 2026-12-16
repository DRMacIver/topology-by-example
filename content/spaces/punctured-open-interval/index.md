---
name: Punctured open interval
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [real-line, real-line]
lean:
  type: ℝ ⊕ ℝ
  module: TopologyByExample.Spaces.PuncturedInterval
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 5, p. 61'}
forms:
  subject: the punctured open interval
---
## Definition

The **punctured open interval** is the subspace
$$
A = \left(0, \tfrac{1}{2}\right) \cup \left(\tfrac{1}{2}, 1\right) \subseteq \mathbb{R}
$$
with the Euclidean subspace topology. It is
[homeomorphic to the disjoint sum of two real lines](results/two-real-lines.md).

## Description

As the disjoint sum of two copies of the [real line](../real-line/index.md), the
punctured open interval is
[completely metrizable](../../theorems/sum-completely-metrizable.md),
[second countable](../../theorems/sum-second-countable.md),
[locally injectively path connected](../../theorems/sum-locally-injectively-path-connected.md) and
[weakly locally compact](../../theorems/sum-weakly-locally-compact.md), yet
[not connected](../../theorems/sum-not-connected.md) and
[not compact](../../theorems/sum-compact.md).

Viewed as a subset of $\mathbb{R}$, $A$ provides elementary counterexamples to
closure and interior identities:
[the interior of its closure is $(0, 1)$](results/ambient-operations.md),
[a union of regular open sets need not be regular open](results/regular-open-union.md),
[closure need not preserve intersections](results/closure-intersection.md), and
[applying the exterior operation twice yields $(0, 1)$](results/exterior-twice.md).
