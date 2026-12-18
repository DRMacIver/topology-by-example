---
name: 'Weakly Lindelöf para-Lindelöf spaces are Lindelöf'
kind: implication
hypotheses: [para-lindelof, weakly-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.Refinements.lindelof_of_para_weak
cross_ids:
  pi-base: [T000640]
---
## Statement

Every weakly Lindelöf para-Lindelöf space is Lindelöf.

## Proof

Take a locally countable open refinement. Cover the space by open
sets each meeting only countably many members of the refinement,
and select countably many of these open sets with dense union.
Every nonempty member of the refinement meets one of the selected
sets, so there are only countably many such members. Choosing an
original cover member containing each of them gives a countable
subcover. $\blacksquare$
