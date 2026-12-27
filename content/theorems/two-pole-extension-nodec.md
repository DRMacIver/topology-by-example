---
name: "Nodec two-pole extensions"
kind: transfer
operator: two-pole-extension
clauses:
  - [~result.nodec, arg1.partition-topology]
  - [~arg1.partition-topology, result.nodec]
status: lean
lean: TopologyByExample.TwoPoleExtension.nodec_iff
lean_proof: "⟨TopologyByExample.TwoPoleExtension.nodec_iff.mp, TopologyByExample.TwoPoleExtension.nodec_iff.mpr⟩"
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) of $X$
is [nodec](../properties/nodec.md) if and only if $X$ has [a partition topology](../properties/partition-topology.md).

## Proof

If $X$ has a nowhere dense singleton, it remains nowhere dense
in the extension but has both poles in its closure. Thus nodec
forces the closure of every singleton of $X$ to have nonempty
interior, which [gives a partition topology](product-nodec-discrete-or-partition.md).

Conversely a nowhere dense subset of the extension meets the
open subspace $X$ in a nowhere dense set. In a partition topology
[this trace is empty](partition-topology-implies-nodec.md).
Every subset of the two poles is closed. $\blacksquare$
