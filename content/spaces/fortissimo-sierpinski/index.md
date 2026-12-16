---
name: "Fortissimo space glued to Sierpiński space"
aliases: ['fortissimo space of size $\aleph_1$ and Sierpiński space glued at their limit points']
cross_ids:
  pi-base: S000226
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.FortissimoSierpinski"
  module: TopologyByExample.Spaces.DomainTheory.Bundle02
---
## Definition

Let $\omega_1$ be the set of countable ordinals, an uncountable set. The
points of the space $X$ are the elements of $\omega_1$ and two further points $p$ and $q$. A set
$U \subseteq X$ is open if, whenever $p \in U$, also $q \in U$ and $U$ contains all but countably
many elements of $\omega_1$.

These sets form a topology: the condition passes to unions, since a union containing $p$ contains a
member containing $p$, and to intersections of two sets, since the union of two countable sets is
countable. Every point other than $p$ is isolated, and the open sets containing $p$ are the sets
containing $p$ and $q$ whose complement is countable.

The subspace $X \setminus \{q\}$ is the [fortissimo space](../../families/fortissimo-spaces/index.md)
on $\omega_1$, with $p$ as its new point: a set $V \subseteq X \setminus \{q\}$ containing $p$ is
open in the subspace exactly when its complement in $X \setminus \{q\}$ is countable, for then
$V \cup \{q\}$ is open in $X$. The subspace $\{p, q\}$ is the
[Sierpiński space](../sierpinski-space/index.md), with $q$ as its open point, since its open sets are
$\emptyset$, $\{q\}$ and $\{p, q\}$.
[The space $X$ is obtained by gluing these two spaces at $p$](results/gluing.md).

## Description

Every point but $p$ is isolated, so the space is [almost discrete](almost-discrete.md), and
[almost discrete spaces are completely normal](../../theorems/almost-discrete-implies-completely-normal.md).
But it is [not R₀](r0.md): $p$ lies in the closure of the isolated point $q$, as in Sierpiński space.
So it is not T₁, since [T₁ spaces are R₀](../../theorems/t1-implies-r0.md), and normality and
complete normality hold here without points being closed.

The space is [Lindelöf](lindelof.md) and
[paracompact](paracompact.md), yet [anticompact](anticompact.md): its compact sets are finite, and
since it is [uncountable](countable.md) it is not σ-compact, as
[anticompact σ-compact spaces are countable](../../theorems/anticompact-sigma-compact-implies-countable.md).
[No sequence of points of $\omega_1$ converges to $p$](results/no-sequence-converges-to-p.md),
although $p$ lies in the closure of $\omega_1$, so the space is [not sequential](sequential.md);
and a countably infinite subset of $\omega_1$ has no accumulation point, so it is
[not limit point compact](limit-point-compact.md). The space is [semiregular](semiregular.md),
[not connected](connected.md) and [not locally connected](locally-connected.md).
