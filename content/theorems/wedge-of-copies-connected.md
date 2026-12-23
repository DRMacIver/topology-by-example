---
name: Connectedness of wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.connected, result.connected]
  - [~result.connected, arg1.connected]
  - [~arg1.path-connected, result.path-connected]
  - [~result.path-connected, arg1.path-connected]
  - [~arg1.strongly-connected, result.strongly-connected]
  - [~result.strongly-connected, arg1.strongly-connected]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.stronglyConnectedSpace_iff
lean_proof: "⟨fun h0 ↦ by have := h0; exact (TopologyByExample.WedgeOfCopies.preconnectedSpace_iff (X := X) (L := Y)).2 h0, fun h0 ↦ by have := h0; exact (TopologyByExample.WedgeOfCopies.preconnectedSpace_iff (X := X) (L := Y)).1 h0, fun h0 ↦ by have := h0; exact (TopologyByExample.WedgeOfCopies.pathPreconnectedSpace_iff (X := X) (L := Y)).2 h0, fun h0 ↦ by have := h0; exact (TopologyByExample.WedgeOfCopies.pathPreconnectedSpace_iff (X := X) (L := Y)).1 h0, fun h0 ↦ by have := h0; exact (TopologyByExample.WedgeOfCopies.stronglyConnectedSpace_iff (X := X) (L := Y)).2 h0, fun h0 ↦ by have := h0; exact (TopologyByExample.WedgeOfCopies.stronglyConnectedSpace_iff (X := X) (L := Y)).1 h0⟩"
---
## Statement

Let $X$ and $L$ be nonempty spaces. The [wedge of copies](../operators/wedge-of-copies.md) $X\bowtie L$ is [connected](../properties/connected.md), [path connected](../properties/path-connected.md) or [strongly connected](../properties/strongly-connected.md) if and only if $X$ has the same property.

## Proof

The projection $\pi:X\bowtie L\to X$ is continuous and surjective. All three properties pass to continuous images, so $X$ has them if the wedge has.

Conversely, the wedge is the union of the copies $\{[x,l]:x\in X\}$ with $l\in L$. Each of them is a continuous image of $X$ and contains the vertex. If $X$ is connected or path connected, then so is each copy, and hence so is their union. If $X$ is strongly connected, then a continuous function $f:X\bowtie L\to\mathbb R$ is constant on each copy. Its value there is the value at the vertex, so $f$ is constant. $\blacksquare$
