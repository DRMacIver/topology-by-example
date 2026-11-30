---
name: If a countable power is perfectly normal, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_pi_nat
lean_proof: "fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_pi_nat"
---
## Statement

If $X^{\mathbb{N}}$ is [perfectly normal](../properties/perfectly-normal.md), then so is $X$.

## Proof

The map $\delta : X \to X^{\mathbb{N}}$ sending a point to the constant sequence is an embedding, by the theorem that [a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md). So $X$ is perfectly normal, by the theorem that [subspaces of perfectly normal spaces are perfectly normal](subspace-perfectly-normal.md). $\blacksquare$

The converse fails: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is [hereditarily Lindelöf](../spaces/sorgenfrey-line/hereditarily-lindelof.md) and regular, hence [perfectly normal](regular-hereditarily-lindelof-implies-perfectly-normal.md), but its square, the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md), is [not normal](../spaces/sorgenfrey-plane/normal.md), and so its countable power is not normal: the plane is homeomorphic to the closed subspace of sequences whose terms after the second are $0$, which is closed since points of the Sorgenfrey line are closed, and [closed subspaces of normal spaces are normal](closed-subspace-normal.md). Hence it is not [perfectly normal](../properties/perfectly-normal.md).
