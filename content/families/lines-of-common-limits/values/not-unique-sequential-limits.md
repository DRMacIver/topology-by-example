---
property: unique-sequential-limits
value: false
when: [approached]
status: lean
lean: TopologyByExample.Alpha.LimitLine.not_unique
lean_proof: 'h_approached.elim fun _ h => TopologyByExample.Alpha.LimitLine.not_unique h.1 h.2'
---
Choose a sequence of distinct points in an infinite $A\subseteq X$
converging to $x$. In $L_x$ this sequence converges to every
point of the real copy. $\blacksquare$
