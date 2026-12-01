---
name: A countable closed refinement with a countable remainder
kind: general
status: lean
lean: TopologyByExample.pointFinite_refinement_of_countable_closed_refinement_countable_remainder
concerns:
  properties: [t1, metacompact]
---
## Statement

Let $\{U_i:i\in I\}$ be a countable open cover of a T₁ space. Suppose there
are closed sets $F_{i,n}\subseteq U_i$, for $i\in I$ and $n\in\mathbb N$, whose
union misses only countably many points. Then the cover has a point-finite
open refinement.

## Proof

The empty space has the empty refinement. Otherwise, add the singleton of each missing point to the closed family and assign it
to a cover member containing that point. This gives a countable closed cover
subordinate to the given open cover. Enumerate this nonempty countable family
as $A_j$, allowing repetitions,
with corresponding open supersets $B_j$. The sets
$B_j\setminus\bigcup_{k<j}A_k$ form the required refinement: a point belongs
to the set corresponding to its first closed-set membership and to no sets
after that index. $\blacksquare$
