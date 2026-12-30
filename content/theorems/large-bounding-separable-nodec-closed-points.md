---
name: 'Counting classes by separating closed points of a nodec space'
kind: general
concerns:
  properties: [nodec, separable, countable-extent, pseudonormal, collectionwise-hausdorff]
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.few_classes
---
## Statement

Assume $\mathfrak b>\aleph_1$. Let $X$ be separable and nodec
with countable extent. If any two distinct closed points have
disjoint open neighbourhoods, the Kolmogorov quotient of $X$ is
countable.

## Proof

The [closed points form a closed Hausdorff subspace](nodec-nonclosed-classes.md).
This subspace is [separable](nodec-separable-countable-extent-closed-subspaces.md),
inherits the nodec property and has
[countable extent](countable-extent-closed-subspace.md).
It is therefore
[countable](large-bounding-separable-hausdorff-nodec-countable-extent-imply-countable.md).

Every other indistinguishability class is [open](nodec-nonclosed-classes.md).
These classes all meet a fixed countable dense set. $\blacksquare$
