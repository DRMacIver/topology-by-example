---
name: 'Countably tight $k_3$-spaces are sequential under PFA'
kind: implication
hypotheses: [k3-space, countable-tightness]
conclusion: sequential
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.sequential_of_pfa_kThree
lean_proof: "TopologyByExample.CompactHausdorff.sequential_of_pfa_kThree (TopologyByExample.SetTheory.PFAFor.base a1)"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Every
[countably tight](../properties/countable-tightness.md)
[$k_3$-space](../properties/k3-space.md) is
[sequential](../properties/sequential.md).

## Proof

A sequentially closed subset has sequentially closed trace on each
compact Hausdorff subspace. Each such subspace inherits countable
tightness, so it is [sequential](pfa-compact-countably-tight-sequential.md).
Thus all these traces are closed. The $k_3$ property gives closedness
in the whole space. $\blacksquare$
