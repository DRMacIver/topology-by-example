---
name: A closed-point wedge is compactly generated iff both summands are
kind: transfer
operator: wedge
lean_universe: shared
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.k2-space, ~arg2.k2-space, result.k2-space]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.k2-space, arg1.k2-space]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.k2-space, arg2.k2-space]
status: lean
lean: TopologyByExample.QuotientTests.generated_wedge
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.QuotientTests.generated_wedge).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.QuotientTests.generated_wedge).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.QuotientTests.generated_wedge).mp h).2⟩"
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
Their [wedge](../operators/wedge.md) is [compactly generated](../properties/k2-space.md)
if and only if both $X$ and $Y$ are compactly generated.

## Proof

Collapsing either summand to the glued point gives a continuous retraction
onto the other. Each retraction is a quotient map since it has a continuous
section. Thus the forward implication follows from
[descent along quotient maps](product-k2-space-reflection.md).

Conversely, suppose both summands are compactly generated and a subset $A$ of the
wedge has closed preimage under every compact Hausdorff probe. Each trace passes the same test,
since we can compose a probe with the inclusion of the summand.
Both traces are therefore closed, so $A$ is closed by the wedge topology.
$\blacksquare$
