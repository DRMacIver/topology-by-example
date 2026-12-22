---
property: countable-tightness
value: false
status: lean
when: [uncountable, cocountable]
lean: TopologyByExample.ExceptionWedge.not_countablyTight
lean_proof: "by let := TopologyByExample.FanWedge.nontrivial; subst c; exact TopologyByExample.ExceptionWedge.not_countablyTight"
---
Choose one point different from $p$ in each arm. The resulting set
accumulates at $p$, but any countable subset can be deleted while
leaving an open neighbourhood of $p$. $\blacksquare$
