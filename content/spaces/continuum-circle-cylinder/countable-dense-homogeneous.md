---
value: false
status: lean
lean: TopologyByExample.CirclePowerCylinder.not_cdh
---
The [construction for continuum powers](../../theorems/continuum-power-not-cdh.md)
gives two countable dense sets $A,B$ in the circle power and a point $p$
to which no sequence in $A$ converges. Each point of $B$ is the limit
of a sequence of other points of $B$.

In the cylinder take the countable dense sets
$$
(A\times\mathbb Q)\cup\{(p,0)\},\qquad B\times\mathbb Q.
$$
Every point of the second set is a limit of a sequence of other points
of that set, keeping the rational coordinate fixed. A homeomorphism
taking the first set onto the second would give a sequence in
$A\times\mathbb Q$ converging to $(p,0)$. Projection onto the circle
power gives a contradiction. $\blacksquare$
