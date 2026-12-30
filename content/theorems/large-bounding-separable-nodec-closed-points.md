---
name: 'If $\mathfrak b>\aleph_1$, a separable nodec space of countable extent with separated closed points has countable Kolmogorov quotient'
kind: general
concerns:
  properties: [nodec, separable, countable-extent, pseudonormal, collectionwise-hausdorff]
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.few_classes
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Let $X$ be a [separable](../properties/separable.md)
[nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md). If any two
distinct closed points have disjoint open neighbourhoods, then the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ is
[countable](../properties/countable.md).

## Proof

The [closed points form a closed Hausdorff subspace](nodec-nonclosed-classes.md).
This subspace is [separable](nodec-separable-countable-extent-closed-subspaces.md),
is [nodec](subspace-nodec.md) and has
[countable extent](countable-extent-closed-subspace.md).
It is therefore
[countable](large-bounding-separable-hausdorff-nodec-countable-extent-imply-countable.md).

Every other indistinguishability class is [open](nodec-nonclosed-classes.md).
These classes all meet a fixed countable dense set. $\blacksquare$
