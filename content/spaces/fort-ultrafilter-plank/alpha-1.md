---
value: true
status: lean
lean: TopologyByExample.FortBeta.alphaOne
---
Let $S_n$ be countably infinite sets converging to $(x,u)$.
In each $S_n$ all but finitely many points have second coordinate $u$,
since [convergent sequences in $K$ are eventually constant](../../theorems/extremally-disconnected-t2-implies-sequentially-discrete.md).
Discard the other points.

Now $x=\infty$, since otherwise the remaining points could not converge
to $(x,u)$ within the fibre. The union of the remaining sets converges
to $(\infty,u)$, as a neighbourhood misses only finitely many points of
this fibre. It contains all but finitely many points of each $S_n$.
$\blacksquare$
