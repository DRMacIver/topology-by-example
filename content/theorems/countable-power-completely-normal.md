---
name: If a countable power is completely normal, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.completely-normal, arg1.completely-normal]
status: lean
lean: TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_pi_nat
lean_proof: "fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_pi_nat"
---
## Statement

If $X^{\mathbb{N}}$ is [completely normal](../properties/completely-normal.md), then so is $X$.

## Proof

The map $\delta : X \to X^{\mathbb{N}}$ sending a point to the constant sequence is an embedding, by the theorem that [a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md). So $X$ is completely normal, by the theorem that [subspaces of completely normal spaces are completely normal](subspace-completely-normal.md). $\blacksquare$

The converse fails: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is [completely normal](../spaces/sorgenfrey-line/completely-normal.md), but its square, the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md), is [not normal](../spaces/sorgenfrey-plane/normal.md), and so its countable power is not normal: the plane is homeomorphic to the closed subspace of sequences whose terms after the second are $0$, which is closed since points of the Sorgenfrey line are closed, and [closed subspaces of normal spaces are normal](closed-subspace-normal.md). Hence it is [not completely normal](completely-normal-implies-normal.md).
