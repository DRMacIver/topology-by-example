---
name: Quasi-regular spaces with half-line charts have a homeomorphism of infinite order
kind: implication
hypotheses: [locally-half-line, quasi-regular]
conclusion: ~torsion-homeomorphism-group
conditions: [nonempty]
status: lean
lean: TopologyByExample.HalfLineBridges.Bends.not_torsion
---
## Statement

Every nonempty [quasi-regular](../properties/quasi-regular.md) space
[locally a Euclidean half-line](../properties/locally-half-line.md)
has a homeomorphism of [infinite order](../properties/torsion-homeomorphism-group.md).

## Proof

On a closed interval $[a,b]$ inside an open line, take an
[increasing homeomorphism](half-line-quasi-regular-small-support.md)
moving an interior point $u$ to the right, extended by the identity
elsewhere. Its successive iterates at $u$ are strictly increasing in
the interval coordinate, so no positive power is the identity.
$\blacksquare$
