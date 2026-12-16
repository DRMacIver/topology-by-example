---
property: second-category
value: false
status: lean
when: [uncountable]
lean: TopologyByExample.ExceptionWedge.not_secondCategory
lean_proof: "TopologyByExample.ExceptionWedge.not_secondCategory b"
---
Cover $X$ by countably many closed nowhere dense sets, adding the
base point to each. This preserves nowhere denseness because $X$
is connected, metrizable and nontrivial. For each set take the union
of its copies in all arms. This union is closed since it contains
$p$ and has closed traces. It has empty interior since a nonempty
open subset would have a nonempty open trace on some arm. The
resulting countable family covers the wedge. $\blacksquare$
