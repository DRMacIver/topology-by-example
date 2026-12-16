---
name: "Poset with two zeros"
aliases: ['$\{-1, 0_a, 0_b\} \cup \{1/n : n \ge 1\}$ with the Alexandrov topology']
cross_ids:
  pi-base: S000152
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PosetTwoZeros"
  module: TopologyByExample.Spaces.General.Bundle08
forms:
  subject: the poset with two zeros
---
## Definition

Let $X = \{-1, 0_a, 0_b\} \cup \{1/n : n \ge 1\}$, where $0_a$ and $0_b$ are two distinct points
(two copies of $0$). Order $X$ by: $-1$ lies below every other point; $0_a$ and $0_b$ are
incomparable, and each lies below every point $1/n$; and the points $1/n$ are ordered as real
numbers. The topology on $X$ has as its open sets the *upper sets*: the sets $U$ such that $x \in U$
and $x \le y$ imply $y \in U$. Unions and intersections of upper sets are upper sets, so this is a
topology. The smallest open set containing a point $x$ is $\{y : y \ge x\}$; in particular the
only open set containing $-1$ is $X$, and every nonempty open set contains $1$.

## Description

Every nonempty open set contains the top point $1$, so the space is
[hyperconnected](hyperconnected.md); and every nonempty closed set contains the bottom point $-1$,
so it is [normal](normal.md), and therefore ultraconnected, since
[normal strongly connected spaces are ultraconnected](../../theorems/normal-strongly-connected-implies-ultraconnected.md)
and [hyperconnected spaces are strongly connected](../../theorems/hyperconnected-implies-strongly-connected.md).
It is [compact](compact.md), since the only open set containing $-1$ is the whole space, and
[scattered](scattered.md).

Yet it is [not completely normal](completely-normal.md): the two zeros are separated but cannot be
separated by open sets, since every open set containing either contains $1$. So a compact
hyperconnected normal space need not be completely normal.

Being [Alexandrov](alexandrov.md) and [countable](countable.md), it is second countable, since
[Alexandrov spaces are first countable](../../theorems/alexandrov-implies-first-countable.md) and
[countable first countable spaces are second countable](../../theorems/countable-first-countable-implies-second-countable.md).
