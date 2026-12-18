---
name: 'Path connected linearly orderable spaces have a unique path class'
kind: implication
hypotheses: [linearly-orderable, path-connected]
conclusion: unique-path-class
status: lean
lean: TopologyByExample.LocallyOrderableSpace.unique
cross_ids:
  pi-base: [T000850]
---
## Statement

In a path connected linearly orderable space any two points are joined by exactly one homotopy class of paths relative to their endpoints.

## Proof

The image of any loop is a connected separable subspace of a generalized
ordered space. It is therefore generalized ordered itself and, by
connectedness, linearly orderable. Hence the image is
[contractible](connected-nonempty-linearly-orderable-separable-implies-contractible.md),
so the loop contracts with its base point fixed.
Given two paths with the same endpoints, follow the first by the
reverse of the second. The resulting loop represents the identity,
so the two paths represent the same class. Path connectedness gives
existence.
$\blacksquare$
