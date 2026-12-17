---
name: Sequential discreteness in a closed-point wedge
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.sequentially-discrete, ~arg2.sequentially-discrete, result.sequentially-discrete]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.sequentially-discrete, arg1.sequentially-discrete]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.sequentially-discrete, arg2.sequentially-discrete]
status: lean
lean: TopologyByExample.ClosedPointWedge.sequentiallyDiscreteSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.sequentiallyDiscreteSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.sequentiallyDiscreteSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), their [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [sequentially discrete](../properties/sequentially-discrete.md) if and only if both $X$ and $Y$ are sequentially discrete.

## Proof

Because both basepoints are closed, each summand embeds into $X \vee Y$, so if $X \vee Y$ is sequentially discrete then both $X$ and $Y$ are sequentially discrete.

Conversely, suppose $X$ and $Y$ are sequentially discrete, and let $(p_n)$ converge to $p$ in $X \vee Y$. Composing with the continuous retractions onto $X$ and $Y$ gives convergent sequences in $X$ and $Y$, which are therefore eventually constant at the respective retracted images of $p$. Since a point of $X \vee Y$ is uniquely determined by its pair of retracted images, $(p_n)$ is eventually equal to $p$. $\blacksquare$
