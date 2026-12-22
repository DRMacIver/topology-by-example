---
name: 'A compact ordinal space followed by an ordinal space'
kind: transfer
operator: sum
clauses:
  - [~arg1.compact, ~arg1.ordinal-space, ~arg2.ordinal-space, result.ordinal-space]
  - [~arg2.compact, ~arg1.ordinal-space, ~arg2.ordinal-space, result.ordinal-space]
status: lean
lean: TopologyByExample.OrdinalTopologySpace.sum
lean_proof: ⟨fun hc h k ↦ by let _ := hc; exact TopologyByExample.OrdinalTopologySpace.sum h k, fun hc h k ↦ by let _ := hc; exact (TopologyByExample.Homeomorph.ordinalTopology_iff (Homeomorph.sumComm X Y)).mpr (TopologyByExample.OrdinalTopologySpace.sum k h)⟩
---
## Statement

If $X$ and $Y$ are [ordinal spaces](../properties/ordinal-space.md) and one of them is [compact](../properties/compact.md), then
the [disjoint sum](../operators/sum.md) $X \sqcup Y$ is an ordinal space.

## Proof

Since $X \sqcup Y$ and $Y \sqcup X$ are homeomorphic, we may suppose that $X$ is compact. Choose well orders that give
the topologies of $X$ and $Y$, and order $X \sqcup Y$ by placing every point of $X$ before every point of $Y$. This is a
well order. We show that its order topology is the topology of the disjoint sum.

If $X$ is empty, there is nothing to prove. Otherwise the compact space $X$ has a
greatest element $m$, since otherwise the open sets $\{y : y < x\}$, $x \in X$, would cover $X$ without a finite
subcover. In the
well order, $X = \{z : z \le m\}$ is a clopen set in the order topology, and so $Y$ is clopen too. Both $X$ and $Y$ are
convex in the well order, so the order topology of $X \sqcup Y$ induces on each its own order topology. So the
two topologies have the same open sets. $\blacksquare$
