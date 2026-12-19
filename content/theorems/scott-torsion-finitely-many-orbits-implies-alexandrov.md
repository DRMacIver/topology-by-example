---
name: Scott spaces with a torsion homeomorphism group and finitely many orbits are Alexandrov
kind: implication
hypotheses: [scott, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrovDiscrete_of_scott_torsion_finitelyManyOrbits
---
## Statement

A space with the [Scott topology](../properties/scott.md),
a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md) is
[Alexandrov](../properties/alexandrov.md).

## Proof

Write $x\leq y$ when $x\in\overline{\{y\}}$. For any $x\leq y$ in the
same orbit, choose a homeomorphism $h$ carrying $x$ to $y$. The successive
iterates of $x$ form an increasing sequence returning to $x$, so $y\leq x$.
A strictly increasing chain thus visits each orbit at most once. Every
nonempty subset has a maximal element.

In a nonempty directed set a maximal element is greatest. It is therefore
comparable in both directions with any supremum of the set. Consequently
every upper set containing the supremum meets the directed set. Every
upper set is Scott open, so arbitrary intersections of open sets are open. $\blacksquare$
