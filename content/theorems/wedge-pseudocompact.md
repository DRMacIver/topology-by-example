---
name: Closed-point wedges and pseudocompactness
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.pseudocompact, ~arg2.pseudocompact, result.pseudocompact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.pseudocompact, arg1.pseudocompact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.pseudocompact, arg2.pseudocompact]
status: lean
lean: TopologyByExample.ClosedPointWedge.pseudocompactSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.pseudocompactSpace_iff.mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.pseudocompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.pseudocompactSpace_iff.mp h).2⟩"
---
## Statement

Let $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). Their
[closed-point wedge sum](../operators/wedge.md) $X\vee Y$ is
[pseudocompact](../properties/pseudocompact.md) if and only if both $X$ and $Y$ are pseudocompact.

## Proof

*If both summands are pseudocompact, so is the wedge.* Suppose that $X$ and $Y$ are pseudocompact and let $f:X\vee Y\to\mathbb R$ be continuous. Its
restrictions to $X$ and to $Y$ are continuous, hence bounded. The two summands cover $X\vee Y$,
so $f$ is bounded.

*If the wedge is pseudocompact, so are both summands.* The map $X\vee Y\to X$ that is the identity on $X$ and sends $Y$ to the basepoint is a continuous
surjection, and similarly for $Y$. A continuous image of a pseudocompact space is pseudocompact, so
both summands are pseudocompact when $X\vee Y$ is. $\blacksquare$
