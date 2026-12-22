---
name: Exchanging two copies of a connected space
kind: general
concerns: {properties: [finitely-generated-homology, connected, rigid, nontrivial-point-stabilizers, homeomorphism-fixed-point-property, finite-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.HomeoGroups.connected_double_tests
---
## Statement

Let $X$ be a nonempty connected space with
[finitely generated homology](../properties/finitely-generated-homology.md).
The sum $X\sqcup X$ admits a homeomorphism without fixed points.
Its homeomorphism group is abelian exactly when $X$ is rigid, and
all its point stabilizers are nontrivial exactly when $X$ admits a
nonidentity homeomorphism. The sum and $X$ agree on finiteness and
torsion of the homeomorphism group and on vanishing of the Euler
characteristic.

## Proof

Each homeomorphism permutes the two components. Those preserving
both form a direct product of two copies of the homeomorphism group
of $X$. Exchanging the components gives a fixed-point-free involution
that swaps these two factors by conjugation. Thus the group is a
finite extension of the direct product and is abelian exactly when
both factors are trivial.

In the rigid case the exchange is the sole nonidentity element,
so every stabilizer is trivial. Otherwise any point is fixed by
a nonidentity map supported on the opposite copy. In each degree
the rational homology of the sum is the direct sum of two copies
of that of $X$, doubling the Euler characteristic. $\blacksquare$
