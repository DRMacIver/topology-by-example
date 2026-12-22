---
value: false
status: lean
lean: TopologyByExample.CondensedLuzinDeletion.not_hasIsolatedPoint
lean_proof: TopologyByExample.CondensedLuzinDeletion.not_hasIsolatedPoint
---
Suppose that $\{x\}$ is open. Then $\{x\}\supseteq V\setminus A$ for some relatively open $V\ni x$ in $C$ and some countable $A$, so $V$
is countable. This contradicts the choice of $C$: every relatively open subset of $C$ containing a point is uncountable,
since only [countably many points](../condensed-generic-luzin-set/cardinality-c.md) of the generic Luzin set lie outside $C$. $\blacksquare$
