---
name: 'The $\alpha_1$ property of closed-point wedges'
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.alpha-1, ~arg2.alpha-1, result.alpha-1]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.alpha-1, arg1.alpha-1]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.alpha-1, arg2.alpha-1]
status: lean
lean: TopologyByExample.ClosedPointWedge.alphaOne_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.alphaOne_iff.mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.alphaOne_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.alphaOne_iff.mp h).2⟩"
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
Their [wedge](../operators/wedge.md) has the
[$\alpha_1$ property](../properties/alpha-1.md) if and only if both summands do.

## Proof

*From the summands to the wedge.* Let $S_n$ be countably infinite sets
converging to the same point $z$. In each summand missing $z$ every trace
of $S_n$ is finite, since the summand is closed. In each summand containing
$z$, the infinite traces converge to $z$. Apply $\alpha_1$ there to those
traces, repeating them if there are only finitely many and doing nothing
if there are none. Take the union of the resulting sets. This union lies
in $\bigcup_n S_n$, misses only finitely many points of each $S_n$, and
converges to $z$ since it is a finite union of converging sets. It is
countably infinite since it almost contains $S_0$.

*From the wedge to the summands.* A sequence of sets converging to a point
in a summand also converges to it in the wedge. The set supplied by
$\alpha_1$ in the wedge lies in the union of the given sets, so it is contained
in the same summand and converges there. $\blacksquare$
