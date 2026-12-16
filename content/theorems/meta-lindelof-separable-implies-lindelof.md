---
name: 'Separable meta-Lindelöf spaces are Lindelöf'
kind: implication
hypotheses: [meta-lindelof, separable]
conclusion: lindelof
status: lean
lean: TopologyByExample.Refinements.lindelof_of_meta_separable
cross_ids:
  pi-base: [T000024]
---
## Statement

Every separable meta-Lindelöf space is Lindelöf.

## Proof

Take a point-countable open refinement and a countable dense set.
Every nonempty member of the refinement contains a point of the dense
set, and each such point lies in only countably many members. Thus
there are only countably many nonempty members. For each choose an
original cover member containing it to obtain a countable subcover. $\blacksquare$
