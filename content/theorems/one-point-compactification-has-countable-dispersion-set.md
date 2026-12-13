---
name: If a one-point compactification has a countable dispersion set, so does the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.has-countable-dispersion-set, arg1.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.CoreOnePointTransfers.hasCountableDispersionSet_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.CoreOnePointTransfers.hasCountableDispersionSet_of_onePoint"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$
[has a countable dispersion set](../properties/has-countable-dispersion-set.md), then so does
$X$.

## Proof

Let $D \subseteq X^*$ be a countable set whose complement $X^* \setminus D$ is totally
disconnected. Set $D_0 = D \cap X$; then $D_0$ is countable. If $C \subseteq X \setminus D_0$ is
connected, its image under the continuous inclusion $X \hookrightarrow X^*$ is a connected subset
of $X^* \setminus D$ and therefore has at most one point. Since the inclusion is injective, $C$
has at most one point. Thus $X \setminus D_0$ is totally disconnected, and $D_0$ is a countable
dispersion set for $X$. $\blacksquare$
