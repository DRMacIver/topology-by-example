---
property: dense-isolated-points
value: true
when: [approached]
status: lean
lean: TopologyByExample.Alpha.LimitLine.denseIsolated
lean_proof: 'h_approached.elim fun _ h => TopologyByExample.Alpha.LimitLine.denseIsolated h.1 h.2'
---
Take an infinite $A\subseteq X$ converging to $x$. Every open set
meeting the real line contains all but finitely many members of
the isolated copy of $A$. $\blacksquare$
