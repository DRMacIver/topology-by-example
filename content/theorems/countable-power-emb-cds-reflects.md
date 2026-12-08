---
name: Countable powers reflect real-line embeddability and countable dispersion sets
kind: transfer
operator: countable-power
clauses:
  - [~result.embeddable-in-real-line, arg1.embeddable-in-real-line]
  - [~result.has-countable-dispersion-set, arg1.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.PolishSpaces.piNat_embeddableInRealLine_of_piNat
lean_proof: "⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_embeddableInRealLine_of_piNat, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_hasCountableDispersionSet_of_piNat⟩"
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ is [embeddable in the real line](../properties/embeddable-in-real-line.md) or [has a countable dispersion set](../properties/has-countable-dispersion-set.md), then so does $X$.

## Proof

Both properties are hereditary and $X$ embeds into $X^{\mathbb{N}}$. $\blacksquare$
