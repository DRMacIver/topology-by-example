---
name: 'Countable $\pi$-weight of closed-point wedges'
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.countable-pi-weight, ~arg2.countable-pi-weight, result.countable-pi-weight]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.countable-pi-weight, arg1.countable-pi-weight]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.countable-pi-weight, arg2.countable-pi-weight]
status: lean
lean: TopologyByExample.ClosedPointWedge.countablePiWeight_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.countablePiWeight_iff.mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablePiWeight_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablePiWeight_iff.mp h).2⟩"
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
Their [wedge](../operators/wedge.md) has
[countable $\pi$-weight](../properties/countable-pi-weight.md) if and only
if both summands do.

## Proof

For a closed point $p$ of a space $Z$, countable $\pi$-weight of $Z$ is
equivalent to countable $\pi$-weight of $Z\setminus\{p\}$. In one direction
keep the members of a countable $\pi$-base contained in the open subspace.
In the other direction take a countable $\pi$-base of the open subspace
and add $\{p\}$ if it is open. Every other nonempty open set meets the
open subspace.

Apply this observation to both summands and to their wedge at the common
point. The punctured wedge is the disjoint sum of the punctured summands.
Countable $\pi$-bases of the two open summands combine by taking their
union, and a countable $\pi$-base of the sum restricts to each open
summand as above. $\blacksquare$
