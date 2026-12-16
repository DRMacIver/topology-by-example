---
name: 'Locally orderable spaces are semilocally simply connected'
kind: implication
hypotheses: [locally-orderable]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.LocallyOrderableSpace.semi
cross_ids:
  pi-base: [T000851]
---
## Statement

Every locally orderable space is semilocally simply connected.

## Proof

Choose an orderable neighbourhood $U$ of a given point.
The image of any loop in $U$ is a connected separable subspace of a generalized
ordered space. It is therefore generalized ordered itself and, by
connectedness, linearly orderable. Hence the image is
[contractible](connected-nonempty-linearly-orderable-separable-implies-contractible.md),
so the loop contracts with its base point fixed.
$\blacksquare$
