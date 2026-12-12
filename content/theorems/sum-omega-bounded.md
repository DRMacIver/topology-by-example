---
name: ω-boundedness and disjoint sums
kind: transfer
operator: sum
lean_universe: shared
rule: iff-all
property: omega-bounded
status: lean
lean: TopologyByExample.Factors.ClosedCover.omega_iff
lean_proof: (TopologyByExample.Factors.ClosedCover.sum (X := X) (Y := Y)).omega_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is [ω-bounded](../properties/omega-bounded.md) if and only if both $X$ and $Y$ are ω-bounded.

## Proof

The two summands are closed subspaces covering the whole space. For a countable set in one summand its closure in that summand equals its ambient closure, by closedness. This proves reflection. Conversely split any countable set into its two traces. Its closure is the union of the closures of these traces, which are compact by assumption. $\blacksquare$
