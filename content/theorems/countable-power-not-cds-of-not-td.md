---
name: Countable powers of non-totally-disconnected spaces lack countable dispersion sets
kind: transfer
operator: countable-power
clauses:
  - [arg1.totally-disconnected, ~result.has-countable-dispersion-set]
  - [arg1.totally-disconnected, ~result.embeddable-in-real-line]
status: lean
lean: TopologyByExample.PolishSpaces.piNat_not_hasCountableDispersionSet_of_not_totallyDisconnected
lean_proof: "⟨fun h ↦ Classical.byContradiction fun hntd ↦ TopologyByExample.PolishSpaces.piNat_not_hasCountableDispersionSet_of_not_totallyDisconnected hntd h, fun h ↦ Classical.byContradiction fun hntd ↦ TopologyByExample.PolishSpaces.piNat_not_embeddableInRealLine_of_not_totallyDisconnected hntd h⟩"
---
## Statement

If $X$ is not [totally disconnected](../properties/totally-disconnected.md), then its [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ neither [has a countable dispersion set](../properties/has-countable-dispersion-set.md) nor is [embeddable in the real line](../properties/embeddable-in-real-line.md).

## Proof

A nondegenerate connected subset $C \subseteq X$ yields the product $C^{\mathbb{N}} \subseteq X^{\mathbb{N}}$, which remains connected after deleting any countable set and cannot embed into $\mathbb{R}$. $\blacksquare$
