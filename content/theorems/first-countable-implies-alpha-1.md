---
name: "First countable spaces have property $\\alpha_{1}$"
kind: implication
hypotheses: [first-countable]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.firstCountable
---
## Statement

First countable spaces have property $\alpha_{1}$.

## Proof

At the common limit $x$, take a decreasing neighbourhood base
$(U_n)_{n\in\mathbb N}$. Put $A=\bigcup_n(S_n\cap U_n)$. It contains
all but finitely many points of each $S_n$, so is countably infinite.
Each $U_m$ contains all contributions from indices $n\ge m$ and misses
only finitely many points from each of the finitely many earlier sets.

The same proof works if one has a countable neighbourhood base only in
the subspace $\{x\}\cup\bigcup_n S_n$, since convergence there is
equivalent to convergence in the ambient space. $\blacksquare$
