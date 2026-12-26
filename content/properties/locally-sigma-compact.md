---
name: "Locally σ-compact"
role: secondary
counted: false
lean: TopologyByExample.LocallySigmaCompactSpace X
lean_invariant: TopologyByExample.LocallySigmaCompactSpace.invariant
forms:
  adjective: "locally σ-compact"
  predicate: "is locally σ-compact"
  negation: "is not locally σ-compact"
  plural: "are locally σ-compact"
  plural_negation: "are not locally σ-compact"
---
## Definition

A space is **locally σ-compact** if each point has a
[σ-compact](sigma-compact.md) neighbourhood with its subspace topology.
The neighbourhood need not be open.

## Motivation

The existence of a [compact neighbourhood at each point](../theorems/weakly-locally-compact-implies-locally-sigma-compact.md)
suffices for local σ-compactness. More generally, countably many compact
sets near each point suffice to make a
[Lindelöf space σ-compact](../theorems/locally-sigma-compact-lindelof-implies-sigma-compact.md).
