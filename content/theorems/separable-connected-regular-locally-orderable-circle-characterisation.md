---
name: Recognising the circle by local but not global orderability
kind: characterisation
hypotheses: [locally-orderable, regular, connected, separable, ~linearly-orderable]
spaces: [circle]
status: lean
lean: TopologyByExample.OrderedRecognition.separableCircle
references:
- {source: pikul-2020-locally-ordered, locator: "Theorem 3.6"}
---
## Statement

A [connected](../properties/connected.md),
[regular](../properties/regular.md),
[separable](../properties/separable.md),
[locally orderable](../properties/locally-orderable.md) space that
admits no [compatible linear order](../properties/linearly-orderable.md)
is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

The space is [compact](noncompact-connected-regular-locally-orderable-implies-linearly-orderable.md),
[Hausdorff](locally-orderable-regular-implies-tychonoff-space.md) and
[locally path connected](connected-regular-separable-locally-orderable-implies-locally-path-connected.md).
It has at least two points and hence no isolated point. Thus it admits
[half-line charts](locally-orderable-locally-path-connected-not-has-isolated-point-implies-locally-half-line.md).
Finitely many such charts cover it, giving second countability.
The [classification of connected one-manifolds with boundary](connected-one-manifold-with-boundary-characterisation.md)
leaves the circle as the only possibility without a compatible linear
order. $\blacksquare$
