---
name: Descending chain of limits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DescendingLimits.Space
  module: TopologyByExample.Spaces.DescendingLimits
forms:
  subject: the descending chain of limits
---
## Definition

Take two disjoint copies of $\mathbb N$, with points $x_n$ and $p_i$
respectively. Isolate every $x_n$. A set $U$ is open if and only
if whenever $p_i\in U$, it contains all $p_j$ with $j\le i$ and
all but finitely many $x_n$. These conditions pass to unions and
finite intersections. Thus the sequence $(x_n)$ converges to every
$p_i$.

## Description

The space is [countable](countable.md) and [normal](normal.md).
It has [countable spread](../../theorems/hereditarily-separable-implies-countable-spread.md)
since it is [hereditarily separable](../../theorems/countable-implies-hereditarily-separable.md).
Thus it is [collectionwise normal](../../theorems/countable-spread-normal-implies-collectionwise-normal.md).
Nevertheless it is [not strongly collectionwise normal](strongly-collectionwise-normal.md).
