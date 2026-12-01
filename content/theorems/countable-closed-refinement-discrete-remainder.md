---
name: A countable closed refinement with a closed discrete remainder
kind: general
status: lean
lean: TopologyByExample.pointFinite_refinement_of_countable_closed_refinement_discrete_remainder
concerns:
  properties: [t1, countably-metacompact]
---
## Statement

Let $\{U_i:i\in I\}$ be a countable open cover of a T₁ space. Suppose there
are closed sets $F_{i,n}\subseteq U_i$ whose union has closed discrete
complement $R$. Then the cover has a point-finite open refinement.

## Proof

Each subset $R\cap U_i$ is closed in the whole space because $R$ is closed
and discrete. Adjoin these sets to the closed family. This gives a countable
closed refinement covering the whole space, so the
[countable remainder criterion](countable-closed-refinement-countable-remainder.md)
applies with empty remainder. $\blacksquare$
