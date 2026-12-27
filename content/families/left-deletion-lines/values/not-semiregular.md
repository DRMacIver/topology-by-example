---
property: semiregular
value: false
status: lean
lean: TopologyByExample.LeftDeletion.Line.not_semiregular
lean_proof: 'TopologyByExample.LeftDeletion.Line.not_semiregular h_thin'
when: [thin]
---
Every closed neighbourhood of $x$ contains an ordinary neighbourhood
of $x$ by the [thin deletion argument](not-regular.md). For a regular
open neighbourhood $V$, apply this to its closure. The ordinary
neighbourhood can be chosen open, so it lies inside the refined
interior of the closure, which is $V$. Thus no regular open
neighbourhood can refine a [neighbourhood deleting a left sequence](../results/barriers.md). $\blacksquare$
