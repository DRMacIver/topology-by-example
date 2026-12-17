---
name: Meagreness of rational crosses
kind: transfer
operator: rational-cross
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.separable, ~arg1.t1, ~arg1.connected, ~result.second-category]
status: lean
lean: TopologyByExample.RationalCross.meagre
lean_proof: "fun _ _ _ h ↦ h TopologyByExample.RationalCross.meagre"
---
## Statement

The [rational cross](../operators/rational-cross.md) over a nontrivial connected separable $T_1$ space
is meagre in itself.

## Proof

The cross is a countable union of horizontal and vertical sections.
Each section is the inverse image of a closed singleton with empty
interior under a continuous open projection. The projections are open
because the selected horizontal and vertical sections are dense in their
respective directions. $\blacksquare$
