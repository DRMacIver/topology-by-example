---
name: If a countable power is countably compact, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.countably-compact, arg1.countably-compact]
status: lean
lean: TopologyByExample.countablyCompactSpace_of_countablyCompactSpace_pi_nat
lean_proof: "fun _ ↦ TopologyByExample.countablyCompactSpace_of_countablyCompactSpace_pi_nat"
---
## Statement

If $X^{\mathbb{N}}$ is [countably compact](../properties/countably-compact.md),
then so is $X$.

## Proof

If $X$ is empty, it is countably compact. Otherwise the projection
$\pi_0 : X^{\mathbb{N}} \to X$ is continuous and surjective, since $x \in X$ is
the image of the constant sequence $(x, x, \dots)$. So $X$ is countably compact,
by the theorem that
[continuous images of countably compact sets are countably compact](continuous-image-countably-compact.md).
$\blacksquare$
