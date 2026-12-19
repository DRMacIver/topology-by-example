---
name: Unit interval
aliases: ['$[0, 1]$', closed unit interval]
cross_ids:
  pi-base: S000158
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: unitInterval
  module: TopologyByExample.Spaces.UnitInterval
references:
  - {source: willard, locator: "27.1, 27.2", note: "paths and path connectedness, with the unit interval as their domain"}
  - {source: steen-seebach-2e, locator: "Example 28", note: "the Euclidean topology on the real line, of which this is a subspace"}
forms:
  subject: the unit interval
---
## Definition

The **unit interval** is the set $I = [0, 1] = \{t \in \mathbb{R} : 0 \le t \le 1\}$
with the topology it inherits from the real line, that is, the topology of the
metric $d(s, t) = |s - t|$.

## Description

The interval is [compact](compact.md) and [metrizable](metrizable.md). So it is
perfectly normal, since
[metrizable spaces are perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md),
and second countable, since [compact spaces are $\sigma$-compact](../../theorems/compact-implies-sigma-compact.md),
[$\sigma$-compact spaces are Lindelöf](../../theorems/sigma-compact-implies-lindelof.md),
[Lindelöf metrizable spaces are separable](../../theorems/lindelof-metrizable-implies-separable.md),
and [separable metrizable spaces are second countable](../../theorems/separable-metrizable-implies-second-countable.md).
It is [injectively path connected](injectively-path-connected.md) and
[locally injectively path connected](locally-injectively-path-connected.md), hence
[path connected](../../theorems/injectively-path-connected-implies-path-connected.md) and
[locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md),
and therefore
[connected](../../theorems/path-connected-implies-connected.md) and
[locally connected](../../theorems/locally-path-connected-implies-locally-connected.md). Being [infinite](finite.md), it is not totally disconnected: a
connected, totally disconnected space is
[discrete](../../theorems/connected-totally-disconnected-implies-discrete.md), and
[compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md).
[Every continuous map of $I$ to itself has a fixed point](results/fixed-point.md).
