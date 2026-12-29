---
value: true
status: lean
lean: TopologyByExample.RefinedRationalColumns.countablePiCharacter
---
The rationals are second countable, so have
[countable $\pi$-weight](../../theorems/second-countable-implies-countable-pi-weight.md).
This [passes to $Y$](../../theorems/nowhere-dense-refinement-countable-pi-weight.md).
Fix a countable $\pi$-base for $Y$ and denote its copy in $C_i$ by
$\mathcal B_i$.

At a point of $C_i$, use $\mathcal B_i$ as a local $\pi$-base.
At $p_a$ use $\bigcup_{n\in\mathbb N}\mathcal B_{a(n)}$.
Every $U(a,S)$ meets $C_{a(n)}$ in a nonempty open set for
$n\in S$, since it omits only finitely many points of this
[infinite column](has-isolated-point.md). Thus it contains a member
of $\mathcal B_{a(n)}$. $\blacksquare$
