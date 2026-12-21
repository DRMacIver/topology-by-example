---
name: Injective paths in connected locally injectively path connected pseudonormal spaces with the fixed-point property
kind: implication
hypotheses: [pseudonormal, fixed-point-property, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.MinimalSeparationFixed.injectivelyPathConnected
---
## Statement

Every [connected](../properties/connected.md),
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
[pseudonormal](../properties/pseudonormal.md) space with the
[fixed-point property](../properties/fixed-point-property.md) is
[injectively path connected](../properties/injectively-path-connected.md).

## Proof

By the fixed-point property, every point closure $\overline{\{x\}}$ contains a
closed singleton $\{y\}$. In a pseudonormal space this allows any two points
with disjoint closures to be separated by open neighbourhoods with disjoint
closures, so the relation of having intersecting point closures is closed in
$X \times X$.

This supplies a closed splicing relation for injective paths. Consequently,
the relation of being equal or joined by an injective path has open equivalence
classes in a locally injectively path connected space, and connectedness forces
a single class. $\blacksquare$
