---
name: Uniform-height cones over nonempty spaces have a nontrivial convergent sequence
kind: transfer
operator: uniform-cone
clauses:
  - [result.has-nontrivial-convergent-sequence]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_hasNontrivialConvergentSequence
lean_proof: "TopologyByExample.CompactHausdorff.uniformCone_hasNontrivialConvergentSequence"
---
## Statement

For every nonempty space $X$, the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ [has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Fixing $x_0 \in X$, the injective sequence $((x_0, 1/(n + 1)))_{n \in \mathbb{N}}$ converges to the apex $v$. $\blacksquare$
