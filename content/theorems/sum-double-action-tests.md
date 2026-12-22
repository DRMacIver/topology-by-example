---
name: Exchanging two copies of a disconnected space
kind: general
concerns: {properties: [finitely-generated-homology, connected, rigid, nontrivial-point-stabilizers, homeomorphism-fixed-point-property, finite-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.HomeoGroups.double_tests
---
## Statement

Suppose $X$ is disconnected and has
[finitely generated homology](../properties/finitely-generated-homology.md).
The sum $X\sqcup X$ admits a homeomorphism without fixed points
and has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).
Its homeomorphism group is abelian exactly when $X$ is rigid. It is
finite or torsion exactly when the group of $X$ has the corresponding
property. The sum has vanishing Euler characteristic exactly when
$X$ does.

## Proof

Exchanging the copies moves every point. Given any point, one
can instead exchange the copies of a nonempty clopen subset missing
its projection, fixing everything else. An automorphism supported
on just one copy commutes with the full exchange only if it is the
identity. Conversely, [two rigid summands](sum-rigid-abelian.md)
give an abelian group.

Finite generation in degree zero gives finitely many path components
and hence finitely many clopen sets. Apply the sum criteria for
[finiteness](sum-finite-clopens-finite-homeomorphism-group.md) and
[torsion](sum-finite-clopens-torsion-homeomorphism-group.md).
In every degree the rational homology is doubled, so the Euler
characteristic is doubled as well. $\blacksquare$
