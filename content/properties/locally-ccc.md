---
name: "Locally ccc"
aliases: ["local countable chain condition"]
role: secondary
counted: false
lean: TopologyByExample.LocallyCCCSpace X
lean_invariant: TopologyByExample.LocallyCCCSpace.invariant
forms:
  adjective: "locally ccc"
  predicate: "is locally ccc"
  negation: "is not locally ccc"
  plural: "are locally ccc"
  plural_negation: "are not locally ccc"
---
## Definition

A space satisfies the **local countable chain condition**, or is
**locally ccc**, if each point has a neighbourhood satisfying the
[countable chain condition](countable-chain-condition.md) in its subspace topology.

## Motivation

A disjoint family of nonempty open sets meets each chosen neighbourhood
in at most countably many members. If countably many neighbourhoods have dense
union, the whole family is countable. This gives the
[countable chain condition in weakly Lindelöf spaces](../theorems/locally-ccc-weakly-lindelof-implies-countable-chain-condition.md).
The local condition also follows from [local separability](../theorems/locally-separable-implies-locally-ccc.md).
