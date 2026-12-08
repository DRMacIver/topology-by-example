---
name: Closed-point wedges and countable dispersion sets
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.has-countable-dispersion-set, ~arg2.has-countable-dispersion-set, result.has-countable-dispersion-set]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.has-countable-dispersion-set, arg1.has-countable-dispersion-set]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.has-countable-dispersion-set, arg2.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_hasCountableDispersionSet_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_hasCountableDispersionSet_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_hasCountableDispersionSet_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_hasCountableDispersionSet_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md) if and only if both $X$ and $Y$ do.

## Proof

Adjoining the glued point to the union of countable dispersion sets of $X$ and $Y$ leaves a disjoint open union of totally disconnected remainders; conversely, restricting a countable dispersion set of $X \vee Y$ to either closed summand yields one there. $\blacksquare$
