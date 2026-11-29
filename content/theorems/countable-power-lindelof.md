---
name: If a countable power is Lindelöf, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.lindelof, arg1.lindelof]
status: lean
lean: TopologyByExample.lindelofSpace_of_lindelofSpace_pi_nat
lean_proof: "fun _ ↦ TopologyByExample.lindelofSpace_of_lindelofSpace_pi_nat"
---
## Statement

If $X^{\mathbb{N}}$ is [Lindelöf](../properties/lindelof.md), then so is $X$.

## Proof

If $X$ is empty, it is Lindelöf. Otherwise the projection
$\pi_0 : X^{\mathbb{N}} \to X$ is continuous and surjective, since $x \in X$ is
the image of the constant sequence $(x, x, \dots)$. So $X$ is Lindelöf, by the
theorem that
[continuous images of Lindelöf spaces are Lindelöf](continuous-image-lindelof.md).
$\blacksquare$

The converse fails: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is
Lindelöf, but its square, the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md),
is not, and neither is its countable power: the plane is homeomorphic to the
subspace of sequences whose terms after the second are $0$, which is closed
since points are closed in the Sorgenfrey line, and a closed subspace of a Lindelöf space is
Lindelöf.
