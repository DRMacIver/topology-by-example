---
value: true
status: lean
lean: TopologyByExample.DistinctStarFan.frechet
---
At a retained point in the closure of $A$ use the
[Fréchet–Urysohn property of the original fan](../opc-sequential-fan/frechet-urysohn.md)
to choose a sequence in $\pi[A]$ tending to that point. Lift
each term to a point of $A$. The lifted sequence converges by
the [neighbourhood definition](index.md).

Inside an open star, only the centre needs attention, since the
other points have [countable neighbourhood bases](../../theorems/first-countable-implies-frechet-urysohn.md). If the centre
itself is in $A$, use a constant sequence. If $A$ meets infinitely
many rays in this star, take one point from each of countably many
distinct rays. Every compact subset of the sum of rays meets only
finitely many of them, so this sequence tends to the centre.
Otherwise one of the finitely many rays must have points of $A$
arbitrarily close to height zero. Indeed, if the heights were
bounded below by $\varepsilon>0$, finitely many compact intervals
$[\varepsilon,1]$ on these rays would cover the trace of $A$ and
miss the centre. Choose a sequence with heights tending to zero.
It converges to the centre since every nonempty compact subset of
the sum of rays has positive minimum height. $\blacksquare$
