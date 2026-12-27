---
value: false
status: lean
lean: TopologyByExample.UpperLexChain.no_witness
---
By the [P-space criterion](../../theorems/p-space-compact-set-of-countable-character.md)
it suffices to rule out nonempty compact open sets. Suppose $U$ is one.
The open sets $B_i\cup A_{i+1}$ cover the space, and finitely many
cover $U$. Let $m$ be the last index for which $U$ meets $B_m$.
Then $p_m\notin U$, since otherwise $U$ would meet $A_{m+1}$.

The nonempty open trace $V=U\cap A_m$ has no least point, by the
[strict ray argument](../upper-lexicographic-initial-segment/c-space.md).
For each $a\in V$ below the maximum, replace $V$ in $U$ by the strict
upper ray in $A_m$ from $a$. This leaves an open set, since it keeps
the maximum of $A_m$ and thus satisfies the condition at $p_{m-1}$
when $m>0$. These sets are nested and cover $U$. Each omits its
defining point $a$, so no finite subfamily covers $U$. $\blacksquare$
