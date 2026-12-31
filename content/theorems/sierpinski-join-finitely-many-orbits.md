---
name: A Sierpiński join has finitely many orbits when both summands do
kind: transfer
operator: sierpinski-join
clauses:
- - ~arg1.finitely-many-orbits
  - ~arg2.finitely-many-orbits
  - result.finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_finitelyManyOrbits
lean_proof: "fun h1 h2 ↦ by let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sierpinskiJoin_finitelyManyOrbits"
---
## Statement

If both $X$ and $Y$ have [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md), then $X \triangleleft Y$ also has finitely many orbits.

## Proof

Extending autohomeomorphisms of $X$ and $Y$ by the identity on the complementary summand shows that every orbit of $X \triangleleft Y$ contains an orbit of $X$ or an orbit of $Y$, so a finite set meeting all orbits of $X$ and all orbits of $Y$ meets all orbits of $X \triangleleft Y$. $\blacksquare$
