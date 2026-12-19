---
name: Compact neighbourhood closures under periodic homeomorphisms
kind: implication
hypotheses: [finitely-many-orbits, torsion-homeomorphism-group, pseudonormal, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.OrbitMinima.locallyRelative
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md),
[pseudonormal](../properties/pseudonormal.md) space with
[finitely many orbits](../properties/finitely-many-orbits.md)
and a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Fix $x$ and take a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md)
$y$ of $x$. The points of $F=\overline{\{y\}}$ are indistinguishable.
As in the [compact point closure argument](torsion-finite-orbits-pseudonormal-compact-closures.md),
$F$ is finite.

Take a compact neighbourhood $K$ of $y$. Its interior contains $F$.
By pseudonormality, separate $F$ and the complement of the interior
by disjoint open sets $U$ and $V$, respectively. Then $x\in U$
because $y\in\overline{\{x\}}$, and $\overline U$ misses $V$.
Thus $\overline U$ is a closed subset of $K$ and is compact. $\blacksquare$
