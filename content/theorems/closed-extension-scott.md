---
name: Scott topology transfer for closed extensions
kind: transfer
operator: closed-extension
clauses:
  - [~result.scott, arg1.scott]
  - [~arg1.scott, ~arg1.d-space, result.scott]
status: lean
lean: TopologyByExample.ClosedExtension.scottTopologySpace_of_dSpace
lean_proof: "⟨fun h ↦ @TopologyByExample.ClosedExtension.scottTopologySpace_of_closedExtension X _ h, fun h₁ h₂ ↦ @TopologyByExample.ClosedExtension.scottTopologySpace_of_dSpace X _ h₁ h₂⟩"
---
## Statement

If $X^+$ [has the Scott topology](../properties/scott.md), then $X$ has the Scott topology; conversely, if $X$ has the Scott topology and is a [$d$-space](../properties/d-space.md), then $X^+$ has the Scott topology.

## Proof

*Reflection.* Every Scott-open set $U \subseteq X$ yields a Scott-open set $U \cup \{p\}$ in $X^+$, which is open in $X^+$ and restricts to $U$ on $X$.

*Forward direction under the $d$-space hypothesis.* Because $X$ is a $d$-space, every nonempty directed subset of $X$ already has a least upper bound inside $X$, so adjoining the isolated top element $p$ creates no new directed suprema. Thus every nonempty Scott-open subset of $X^+$ has the form $U \cup \{p\}$ with $U \subseteq X$ Scott-open, and is therefore open in $X^+$. $\blacksquare$
