---
name: "Khalimsky line"
aliases: [digital line]
cross_ids:
  pi-base: S000051
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.KhalimskyLine"
  module: TopologyByExample.Spaces.DomainTheory.Bundle02
forms:
  subject: the Khalimsky line
---
## Definition

For $n \in \mathbb{Z}$ let $U_n = \{n\}$ if $n$ is odd and $U_n = \{n - 1, n, n + 1\}$ if $n$ is
even. The **Khalimsky line** is $\mathbb{Z}$ with the topology in which a set $U$ is open if, for
every even $n \in U$, both $n - 1$ and $n + 1$ lie in $U$. Unions and intersections of such sets
are again such sets, so this is a topology. Each $U_n$ is open, and it is the smallest open set
containing $n$; so the sets $U_n$ form a base, and the topology is the one they generate.

Thus the odd integers are open points, and the even integers are closed points, each in the
closure of its two odd neighbours. Equivalently, the open sets are the upper sets of the *zigzag
order* on $\mathbb{Z}$, in which each even integer lies below its two neighbours and there are no
other relations.

## Description

The space is [connected](connected.md): a set that is both open and closed contains the
neighbours of each of its points. It is therefore path connected, since it is
[Alexandrov](alexandrov.md) and
[connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md).
A point of a connected space is a *cut point* if removing it leaves a subspace that is not
connected, and [every point of the Khalimsky line is a cut point](results/cut-points.md). Yet the space is [scattered](scattered.md), every nonempty subset
having an isolated point. So a connected space with more than one point can be scattered.

Every point has a finite smallest neighbourhood, and the space is
[locally relatively compact](locally-relatively-compact.md),
[paracompact](paracompact.md) and [semiregular](semiregular.md). Being [countable](countable.md)
and Alexandrov, it is second countable, since
[countable first countable spaces are second countable](../../theorems/countable-first-countable-implies-second-countable.md)
and [Alexandrov spaces are first countable](../../theorems/alexandrov-implies-first-countable.md).
The even integers form an infinite closed discrete set, so the space is
[not limit point compact](limit-point-compact.md), and hence not countably compact, since
[countably compact spaces are limit point compact](../../theorems/countably-compact-implies-limit-point-compact.md).
It is not normal: being countable and connected it is strongly connected, since
[connected countable spaces are strongly connected](../../theorems/connected-countable-implies-strongly-connected.md),
and [normal strongly connected spaces are ultraconnected](../../theorems/normal-strongly-connected-implies-ultraconnected.md),
while [ultraconnected spaces are limit point compact](../../theorems/ultraconnected-implies-limit-point-compact.md).
So a paracompact semiregular space need not be normal.
