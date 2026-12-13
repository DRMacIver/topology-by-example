---
value: true
status: lean
lean: TopologyByExample.RealsCocountablePoint.closedRetracts
---
Let $r$ retract the space onto $A$. If a sequence in $A \cap \mathbb R$
converges to $x$ in the real line, it also converges to $r(x)$ in $X$
by continuity. [No real sequence converges to infinity](results/no-sequence-converges-to-infinity.md),
so $r(x)$ is real and must equal $x$. Thus $A \cap \mathbb R$ is closed
in the real line.

If $\infty \in A$, this suffices since the real line is open. Otherwise
$r(\infty)$ is real. If $A$ contained a second point, disjoint open
intervals about the two would pull back to disjoint nonempty open sets,
one containing $\infty$. This is impossible since every neighbourhood
of $\infty$ is dense. Thus $A$ is a closed singleton in this case. $\blacksquare$
