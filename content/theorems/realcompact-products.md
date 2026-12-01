---
name: Arbitrary products of realcompact spaces are realcompact
kind: general
status: lean
lean: TopologyByExample.RealcompactSpace.pi
references:
- source: gillman-jerison
  locator: Theorem 8.11
concerns:
  properties:
  - realcompact
  operators:
  - product
  - countable-power
---
## Statement

If each $X_i$ is realcompact, then $\prod_i X_i$ is realcompact.

## Proof

Embed each $X_i$ as a closed subspace of a power $\mathbb R^{J_i}$. The product of these embeddings is an embedding with closed image: its image is the intersection of the inverse images of the individual closed images under the coordinate projections. The product $\prod_i\mathbb R^{J_i}$ is homeomorphic to $\mathbb R^{\bigsqcup_iJ_i}$. Thus the product has a closed embedding into a power of $\mathbb R$. $\blacksquare$
