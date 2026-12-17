---
property: sigma-compact
value: false
status: lean
when: [uncountable, sequences, cocountable]
lean: TopologyByExample.ExceptionWedge.not_sigmaCompact
lean_proof: "by subst c; exact TopologyByExample.ExceptionWedge.not_sigmaCompact"
---
Choose one point different from $p$ in each arm. A compact set
can contain only finitely many chosen points. Otherwise delete
countably infinitely many of them and cover the compact set by
the remaining open set and all punctured arms. This cover has no
finite subcover. Thus countably many compact sets miss some chosen
point. $\blacksquare$
