---
name: Interval refined by deleting sets with countable closure
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CountableClosureInterval.Space
  module: TopologyByExample.Spaces.CountableClosureInterval
forms:
  subject: the interval refined by deleting sets with countable closure
---
## Definition

Start with the interval $J=[0,5]$ in its usual topology. On the same
set take as a basis all $U\setminus D$ where $U$ is open in $J$ and
the closure of $D$ in $J$ is countable. These sets cover $J$ and are
closed under finite intersections since the closure of a finite union
is the union of the closures. Write $X$ for the resulting space.

Equivalently, $W$ is open in $X$ if for each $x\in W$ there are an
open neighbourhood $U$ of $x$ in $J$ and a countable closed set $C$
in $J$ with $U\setminus C\subseteq W$. Given a basic neighbourhood
inside $W$, take $C$ to be the closure of its deleted set. Conversely,
given $U$ and $C$, deleting $C\setminus\{x\}$ from $U$ gives a basic
neighbourhood inside $W$.

## Description

This [Hausdorff](t2.md) space is
[subparacompact](subparacompact.md) and
[strategically Menger](strategically-menger.md), hence
[$\omega$-Menger](../../theorems/strategically-menger-implies-omega-menger.md).
Its [compact sets are finite](anticompact.md), so it is
[$k$-Menger](../../theorems/anticompact-omega-menger-implies-k-menger.md).
It is [not Rothberger](rothberger.md).
The [$k$-Rothberger property would imply the $\omega$-Rothberger property](../../theorems/anticompact-k-rothberger-implies-omega-rothberger.md)
and hence the [Rothberger property](../../theorems/omega-rothberger-implies-rothberger.md).
