---
name: 'Generalized ordered spaces are semilocally simply connected'
kind: implication
hypotheses: [go-space]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.LocallyOrderableSpace.semiGO
cross_ids:
  pi-base: [T000852]
---
## Statement

Every generalized ordered space is semilocally simply connected.

## Proof

The image of any loop is a connected separable subspace of a generalized
ordered space. It is therefore generalized ordered itself and, by
connectedness, linearly orderable. Hence the image is
[contractible](connected-nonempty-linearly-orderable-separable-implies-contractible.md),
so the loop contracts with its base point fixed.
Thus the whole space serves as the required neighbourhood at each point.
$\blacksquare$
