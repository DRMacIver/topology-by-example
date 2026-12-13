---
name: Uncountable cofinite spaces are strongly Choquet
kind: implication
hypotheses:
- has-cofinite-topology
- ~countable
conclusion: strongly-choquet
status: lean
lean_proof: "@TopologyByExample.StronglyChoquetSpace.cofinite X _ ⟨h2⟩ inferInstance"
lean: TopologyByExample.StronglyChoquetSpace.cofinite
---
## Statement

Uncountable cofinite spaces are strongly Choquet.

## Proof

The union of the finite complements of all marked sets is countable, so some point belongs to them all. $\blacksquare$
