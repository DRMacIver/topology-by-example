---
name: If a countable power is normal, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.normal, arg1.normal]
status: lean
lean: TopologyByExample.normalSpace_of_normalSpace_pi_nat
lean_proof: "fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_pi_nat"
---
## Statement

If $X^{\mathbb{N}}$ is [normal](../properties/normal.md), then so is $X$.

## Proof

The map $\delta : X \to X^{\mathbb{N}}$ sending a point to the constant sequence is continuous, the projection $\pi_0 : X^{\mathbb{N}} \to X$ onto the first coordinate is continuous, and $\pi_0(\delta(x)) = x$. So $X$ is normal, by the theorem that [a retract of a normal space is normal](retract-normal.md). $\blacksquare$

The converse fails: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is [completely normal](../spaces/sorgenfrey-line/completely-normal.md), hence [normal](completely-normal-implies-normal.md), but its square, the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md), is [not normal](../spaces/sorgenfrey-plane/normal.md), and so its countable power is not normal: the plane is homeomorphic to the closed subspace of sequences whose terms after the second are $0$, which is closed since points of the Sorgenfrey line are closed, and [closed subspaces of normal spaces are normal](closed-subspace-normal.md).
