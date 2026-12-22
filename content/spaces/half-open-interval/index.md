---
name: 'Interval $[0, 1)$'
aliases: ['$[0, 1)$', half-open unit interval]
cross_ids:
  pi-base: S000210
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.HalfOpenInterval.nonempty}
lean:
  type: "Set.Ico (0 : ℝ) 1"
  module: TopologyByExample.Spaces.HalfOpenInterval
forms:
  subject: 'the interval $[0, 1)$'
---
## Definition

The space is the set $J = [0, 1) = \{t \in \mathbb{R} : 0 \le t < 1\}$ with the
topology it inherits from the [real line](../real-line/index.md), that is, the
topology of the metric $d(s, t) = |s - t|$.

## Description

The interval $J$ is the [unit interval](../unit-interval/index.md) with one end
point removed. Like the unit interval it is
[metrizable](metrizable.md), [σ-locally compact](sigma-locally-compact.md),
[injectively path connected](injectively-path-connected.md) and
[locally injectively path connected](locally-injectively-path-connected.md), but it is
[not compact](compact.md). Being metrizable and weakly locally compact, it is
completely metrizable, since
[metrizable weakly locally compact spaces are completely metrizable](../../theorems/metrizable-weakly-locally-compact-implies-completely-metrizable.md),
although the metric $|s - t|$ is not complete on $J$.

[Up to homeomorphism it is the closed half-line $[0, \infty)$](results/homeomorphic-to-half-line.md),
and adding back the missing end point recovers the unit interval:
[its one-point compactification is $[0, 1]$](results/one-point-compactification.md).
[It is homeomorphic neither to the real line nor to $[0, 1]$](results/not-homeomorphic.md).
