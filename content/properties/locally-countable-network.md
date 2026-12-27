---
name: "Locally has a countable network"
role: secondary
counted: false
lean: TopologyByExample.LocallyCountableNetwork X
lean_invariant: TopologyByExample.LocallyCountableNetwork.invariant
forms:
  noun: "local countable network"
  predicate: "locally has a countable network"
  negation: "does not locally have a countable network"
  plural: "locally have a countable network"
  plural_negation: "do not locally have a countable network"
---
## Definition

A space **locally has a countable network** if each point has a
neighbourhood which, as a subspace, has a [countable network](countable-network.md).

## Motivation

Network elements need not be open. This allows the local condition to
apply to [every locally countable space](../theorems/locally-countable-implies-locally-countable-network.md),
using singletons. It gives both
[separable neighbourhoods](../theorems/locally-countable-network-implies-locally-separable.md)
and [Lindelöf neighbourhoods](../theorems/locally-countable-network-implies-locally-lindelof.md).
