---
name: Fan over a $\lambda'$-set
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.LambdaPrimeFan.Space
  module: TopologyByExample.Spaces.LambdaPrimeFanWitness
forms:
  subject: the fan over a $\lambda'$-set
---
## Definition

Fix an [uncountable $\lambda'$-set](../../theorems/uncountable-lambda-prime-set.md)
$H$ in Cantor space $2^{\mathbb N}$, a compatible metric and a dense
sequence $(d_m)$ in Cantor space.

The points of the fan are an apex $v$ and the pairs $(m,k)\in\mathbb N^2$.
To $(m,k)$ assign the open ball $B(m,k)$ of radius $1/(k+1)$ about
$d_m$. Assign to $v$ the empty ball of radius zero about $d_0$.
Write $B(p)$ for the ball assigned to a point $p$ of the fan.

Call a sequence $(p_i)$ **admissible** if the radii of its balls tend
to zero and each $y\in H$ belongs to only finitely many $B(p_i)$,
counting repetitions. Every set missing $v$ is open. A set containing
$v$ is open if it contains a tail of each admissible sequence. The
tail condition is preserved by finite intersections and by enlargement,
so these rules define a topology.

## Description

This is a [countable](countable.md), [zero-dimensional](zero-dimensional.md)
[T₁ space](t1.md). Its [only nonisolated point](almost-discrete.md) is the
apex. The $\lambda'$ condition makes the space
[strictly Fréchet–Urysohn](strictly-frechet-urysohn.md), while
uncountability of $H$ prevents a [countable local base](first-countable.md)
at the apex. Consequently it is [not a $W$-space](w-space.md).
