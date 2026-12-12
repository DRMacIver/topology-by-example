---
name: Sorgenfrey line
aliases: [lower limit topology, right half-open interval topology]
cross_ids:
  steen-seebach: [51]
  pi-base: S000043
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SorgenfreyLine
  module: TopologyByExample.Spaces.SorgenfreyLine
references:
  - {source: steen-seebach-2e, locator: "Example 51", note: "as the right half-open interval topology"}
forms:
  subject: the Sorgenfrey line
---
## Definition

The **Sorgenfrey line** $\mathbb{S}$ is the set $\mathbb{R}$ with the topology
that has as a base the half-open intervals
$[a, b) = \{x : a \le x < b\}$, $a < b$. They form a base for a topology: they
cover $\mathbb{R}$, and the intersection of two of them is empty or again an
interval of this form.

## Description

The line is [first countable](first-countable.md), [separable](separable.md),
[Lindelöf](lindelof.md) and [Hausdorff](t2.md), but it is
[not second countable](second-countable.md). Since
[separable metrizable spaces are second countable](../../theorems/separable-metrizable-implies-second-countable.md),
it is not metrizable. So a first countable, separable, Lindelöf Hausdorff space
need not be second countable or metrizable.

Its square is the [Sorgenfrey plane](../sorgenfrey-plane/index.md), which is not
Lindelöf; thus a product of two Lindelöf spaces need not be Lindelöf.

The line is [completely normal](completely-normal.md) and
[hereditarily Lindelöf](hereditarily-lindelof.md); being regular, it is
therefore perfectly normal, since
[regular hereditarily Lindelöf spaces are perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md).
Its square, the Sorgenfrey plane, is [not normal](../sorgenfrey-plane/normal.md).
