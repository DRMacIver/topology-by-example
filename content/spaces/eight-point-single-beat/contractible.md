---
value: true
status: lean
lean: TopologyByExample.SingleBeat.contractible
---
We can delete [beat points](../../theorems/finite-t0-relative-beat-points.md)
until only $c$ remains. Each column gives a point to delete, from left
to right, and the point to which it retracts.

$$
\begin{array}{c|ccccccc}
 \text{delete} & e & a & d & g & h & b & f \\
 \text{retract to} & h & d & b & f & f & f & c
\end{array}
$$

For $e,a,b$ the target is the least point strictly above the point
being deleted in the remaining order. For $d,g,h,f$ it is the greatest
point strictly below. Thus this
[dismantling gives a contraction fixing $c$](../../theorems/finite-t0-pointed-dismantling.md).
$\blacksquare$
