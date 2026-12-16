---
name: 'A generic point in a subparacompact space forces a focal point'
kind: implication
hypotheses: [has-generic-point, ~has-focal-point]
conclusion: ~subparacompact
status: lean
lean: TopologyByExample.Refinements.not_subpara_of_generic_no_focal
cross_ids:
  pi-base: [T000749]
---
## Statement

A space with a generic point and no focal point is not subparacompact.

## Proof

Since no point is focal, the proper open sets cover the space.
Every nonempty open set contains the generic point, so a refinement
covering it exactly once would have only one nonempty member.
This member would be the whole space, contradicting refinement. $\blacksquare$
