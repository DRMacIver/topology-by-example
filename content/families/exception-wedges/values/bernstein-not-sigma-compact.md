---
property: sigma-compact
value: false
status: lean
when: [uncountable, bernstein]
lean: TopologyByExample.ExceptionWedge.bernstein_not_sigmaCompact
lean_proof: "by subst b; exact TopologyByExample.ExceptionWedge.bernstein_not_sigmaCompact"
---
Collapse all arms but one to $p$. This continuous surjection onto
[Bernstein’s connected set](../../../spaces/bernstein-connected-set/index.md)
would carry a countable compact cover to one there. $\blacksquare$
