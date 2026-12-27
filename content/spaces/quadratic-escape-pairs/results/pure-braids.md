---
name: 'A pure braid group retract'
status: lean
lean: TopologyByExample.escape_split_pure_braids
order: 40
---
## Statement

At each base point the fundamental group of $\mathcal E$ has a
group retract isomorphic to $F_2\times\mathbb Z$, where $F_2$
is free on two generators.

## Proof

Apply the fundamental group to the [homotopy section](triples.md).
The path traced out by the homotopy identifies the target base
points. Use [path connectedness](../path-connected.md) to return
to the chosen source base point. Any inner automorphism left by
this choice can be inverted on the target before applying the
section. This splits off the [pure braid group on three strands](../../ordered-plane-triples/results/pure-braids.md). $\blacksquare$
