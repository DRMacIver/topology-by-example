---
property: countable-tightness
value: false
status: lean
when: [uncountable, cocountable]
lean: TopologyByExample.ExceptionWedge.not_countablyTight
lean_proof: "by subst c; exact TopologyByExample.ExceptionWedge.not_countablyTight"
---
Choose a point different from $p$ in each arm. Their set accumulates
at $p$, but deleting any countable subset leaves an open neighbourhood of $p$. $\blacksquare$
