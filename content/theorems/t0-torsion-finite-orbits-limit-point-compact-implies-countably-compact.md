---
name: Countable compactness from limit point compactness and finite orbits and torsion
kind: implication
hypotheses: [t0, torsion-homeomorphism-group, finitely-many-orbits, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.OrbitCovers.countablyCompact_of_limitPointCompact
---
## Statement

Every [T₀](../properties/t0.md) [limit point compact](../properties/limit-point-compact.md) space with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [countably compact](../properties/countably-compact.md).

## Proof

Each orbit is [an antichain in the specialisation order](t0-torsion-finitely-many-orbits-implies-d-space.md).
Starting at any point, a strict descent therefore stops after finitely
many steps at a closed point. Thus every point has a closed specialisation.
Suppose a countable open cover $(U_n)$ has no finite subcover.
For each $n$ choose a point outside $U_0\cup\cdots\cup U_n$ and let
$p_n$ be a closed specialisation of it. Then $p_n$ too lies outside
this union.

Each $U_k$ contains only finitely many terms, so the range of the
sequence is infinite. Yet at any $x\in U_k$ we can delete from $U_k$
all the $p_n$ it contains other than $x$. Since these are closed points,
this leaves a neighbourhood of $x$ witnessing that $x$ is not an
accumulation point of the range. This contradicts limit point compactness. $\blacksquare$
