---
name: Closed retracts pass from a wedge to both summands
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.closed-retracts, arg1.closed-retracts]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.closed-retracts, arg2.closed-retracts]
status: lean
lean: TopologyByExample.SatX2.Wedge.closedRetracts_of_wedge
lean_proof: >-
  ⟨fun a b h ↦ by let := a; let := b; let := h; exact (TopologyByExample.SatX2.Wedge.closedRetracts_of_wedge (X := X) (Y := Y)).1,
  fun a b h ↦ by let := a; let := b; let := h; exact (TopologyByExample.SatX2.Wedge.closedRetracts_of_wedge (X := X) (Y := Y)).2⟩
---
## Statement

Let $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
If [every retract is closed](../properties/closed-retracts.md) in their
[closed-point wedge](../operators/wedge.md) $X\vee Y$, the same holds in $X$
and in $Y$.

## Proof

Collapse $Y$ to the common point to retract $X\vee Y$ onto $X$.
Let $A$ be a retract of $X$. Composing the collapse with its retraction
gives a retraction of the wedge onto $A$. Hence $A$ is closed in the
wedge and therefore in $X$. Exchanging the roles of $X$ and $Y$ gives
the same for $Y$. $\blacksquare$
