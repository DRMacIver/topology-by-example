---
name: $C$-spaces with a torsion homeomorphism group and finitely many orbits are Alexandrov
kind: implication
hypotheses: [c-space, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrovDiscrete_of_cSpace_torsion_finitelyManyOrbits
---
## Statement

A [$C$-space](../properties/c-space.md) with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md) is
[Alexandrov](../properties/alexandrov.md).

## Proof

Fix $x$. By the $C$-space condition, the set of $y$ with
$x\in\operatorname{int}(\uparrow y)$ is nonempty. Choose a maximal such
$y$ by the [finite orbit argument](scott-torsion-finitely-many-orbits-implies-alexandrov.md).

For any open neighbourhood $U$ of $x$, choose
$z\in U\cap\operatorname{int}(\uparrow y)$ with
$x\in\operatorname{int}(\uparrow z)$. Then $y\leq z$, so maximality gives
$z\leq y$. Thus $y\in U$ and $\uparrow y\subseteq U$. It follows that
$\operatorname{int}(\uparrow y)$ is a least open neighbourhood of $x$.
Hence arbitrary intersections of open sets are open. $\blacksquare$
