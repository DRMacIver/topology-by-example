---
name: Countable extent reflected by closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.countable-extent
  - arg1.countable-extent
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.countable-extent
  - arg2.countable-extent
status: lean
lean: TopologyByExample.Factors.ClosedCover.extent
lean_proof: ⟨fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).extent h).1, fun _ _ h
  ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).extent h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). If the [closed-point wedge](../operators/wedge.md) $X\vee Y$ has [countable extent](../properties/countable-extent.md), then both $X$ and $Y$ have countable extent.

## Proof

The two summands are closed subspaces covering the whole space. An uncountable subset of one summand has an accumulation point in the wedge. This point belongs to the same summand by closedness. Every relative neighbourhood there still meets the subset away from the point. $\blacksquare$
