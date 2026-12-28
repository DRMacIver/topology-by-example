---
name: 'The cusp obstructs bounded turning in every intermediate set'
status: lean
lean: TopologyByExample.not_isBoundedTurning_of_cardioid_subset
order: 13
---
## Statement

Let $S$ contain the cardioid curve
$\{\lambda/2-\lambda^2/4:|\lambda|=1\}$ and satisfy $S\subseteq M$.
Then $S$ fails [bounded turning](../../../theorems/bounded-turning-local.md).

## Proof

The [real trace](real-trace.md) stops at $1/4$. If $S$ had bounded turning,
the [slope bound for conjugate pairs](../../../theorems/bounded-turning-reflection.md)
would give a $D\ge1$ with
$$
 \operatorname{Re}z-1/4\le D|\operatorname{Im}z|
$$
for every point of the cardioid curve, since its conjugate belongs to
the same curve. For $\lambda=x+iy$ on the unit circle and
$z=\lambda/2-\lambda^2/4$ one has
$$
 \operatorname{Re}z-1/4=x(1-x)/2,\qquad \operatorname{Im}z=y(1-x)/2.
$$
Take $\lambda=(D+1+i)/|D+1+i|$. Then $x<1$ and $x>D|y|$,
contradicting the bound. $\blacksquare$
