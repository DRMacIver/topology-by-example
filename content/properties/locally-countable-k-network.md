---
name: "Locally has a countable $k$-network"
role: secondary
counted: false
lean: TopologyByExample.LocallyCountableKNetwork X
lean_invariant: TopologyByExample.LocallyCountableKNetwork.invariant
forms:
  noun: "local countable $k$-network"
  predicate: "locally has a countable $k$-network"
  negation: "does not locally have a countable $k$-network"
  plural: "locally have a countable $k$-network"
  plural_negation: "do not locally have a countable $k$-network"
---
## Definition

A space **locally has a countable $k$-network** if each point has a
neighbourhood which, as a subspace, has a
[countable $k$-network](countable-k-network.md).

## Motivation

A $k$-network controls how compact sets sit in open sets.
To use several neighbourhoods at once, one may need to divide a compact set
into smaller compact pieces. This is possible when compact subspaces are
Hausdorff. In that case the [Lindelöf property suffices to obtain a
countable $k$-network](../theorems/locally-countable-k-network-lindelof-k1-hausdorff-implies-countable-k-network.md)
for the whole space.
