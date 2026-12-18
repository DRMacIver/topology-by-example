---
property: sigma-compact
value: false
status: lean
when: [uncountable, cocountable]
lean: TopologyByExample.ExceptionWedge.not_sigmaCompact
lean_proof: "by subst c; exact TopologyByExample.ExceptionWedge.not_sigmaCompact"
---
Choose a point off $p$ in every arm. If a compact subset contained
infinitely many chosen points, delete countably infinitely many of
them. The complement is open and together with all punctured arms
would cover the compact subset without admitting a finite subcover.
Thus countably many compact subsets cannot cover the chosen points. $\blacksquare$
