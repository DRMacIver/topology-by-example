---
name: Indiscrete double preserves finitely many orbits
kind: transfer
operator: indiscrete-double
clauses:
  - [~arg1.finitely-many-orbits, result.finitely-many-orbits]
status: lean
lean: TopologyByExample.IndiscreteDouble.finitelyManyOrbitsSpace
lean_proof: "fun h ↦ let _ := h; TopologyByExample.IndiscreteDouble.finitelyManyOrbitsSpace"
---
## Statement

If $X$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md),
then so does its [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$.

## Proof

Every autohomeomorphism $h$ of $X$ extends to $h \times \mathrm{id}_{I_2}$ on $X \times I_2$,
and swapping the two points of $I_2$ gives an autohomeomorphism mapping $(x, 0)$ to $(x, 1)$
for every $x \in X$. Hence the map sending the orbit of $x$ in $X$ to the orbit of $(x, 0)$
in $X \times I_2$ is a well-defined surjection onto the orbits of $X \times I_2$. $\blacksquare$
