---
name: A closed-point wedge is pseudoradial iff both summands are
kind: transfer
operator: wedge
lean_universe: shared
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.pseudoradial, ~arg2.pseudoradial, result.pseudoradial]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.pseudoradial, arg1.pseudoradial]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.pseudoradial, arg2.pseudoradial]
status: lean
lean: TopologyByExample.QuotientTests.pseudo_wedge
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.QuotientTests.pseudo_wedge).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.QuotientTests.pseudo_wedge).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.QuotientTests.pseudo_wedge).mp h).2⟩"
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
Their [wedge](../operators/wedge.md) is [pseudoradial](../properties/pseudoradial.md)
if and only if both $X$ and $Y$ are pseudoradial.

## Proof

Collapsing either summand to the glued point gives a continuous retraction
onto the other. Each retraction is a quotient map since it has a continuous
section. Thus the forward implication follows from
[descent along quotient maps](product-pseudoradial-reflection.md).

Conversely, suppose both summands are pseudoradial and a subset $A$ of the
wedge is radially closed. Each trace passes the same test,
since we can apply the inclusion to a convergent well-ordered net in the summand.
Both traces are therefore closed, so $A$ is closed by the wedge topology.
$\blacksquare$
