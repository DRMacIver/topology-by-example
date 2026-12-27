---
property: countable-pi-character
value: false
when: [nonempty]
status: lean
lean: TopologyByExample.PowerRows.not_piCharacter
lean_proof: "TopologyByExample.PowerRows.not_piCharacter m A"
---
Fix a factor and a point of the product. Suppose a countable family
of nonempty open sets forms a local $\pi$-base there. Each projects
onto a nonempty open set in this factor, hence contains in its
projection a cylinder restricting finitely many columns.

Choose a column outside the countable union of these supports. In each
cylinder either bit at that column occurs, by
[density of the rows](../results/density.md). The neighbourhood fixing
this bit to its value at the given point therefore contains none of
the proposed sets. $\blacksquare$
