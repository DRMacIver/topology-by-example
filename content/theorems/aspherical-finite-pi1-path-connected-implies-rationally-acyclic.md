---
name: Rational acyclicity for path-connected aspherical spaces with finite fundamental group
kind: implication
hypotheses: [aspherical, finite-fundamental-group, path-connected]
conclusion: rationally-acyclic
conditions: [nonempty]
status: lean
lean: TopologyByExample.AveragedCones.rationallyAcyclic
---
## Statement

Every nonempty [path-connected](../properties/path-connected.md)
[aspherical](../properties/aspherical.md) space with
[finite fundamental group](../properties/finite-fundamental-group.md)
is [rationally acyclic](../properties/rationally-acyclic.md).

## Proof

The [positive rational homology groups vanish](aspherical-finite-pi1-positive-rational-homology.md).
There is exactly one path component, so $H_0(X;\mathbb Q)\cong\mathbb Q$.
$\blacksquare$
