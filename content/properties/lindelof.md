---
name: Lindelöf
aliases: [finally compact]
cross_ids:
  steen-seebach: lindelof
  pi-base: P000018
  mathlib: LindelofSpace
lean: LindelofSpace X
references:
  - {source: steen-seebach-2e, locator: "p. 19", note: "definition"}
  - {source: engelking, locator: "Section 3.8, p. 192", note: "defines Lindelöf spaces to be regular"}
  - {source: steen-seebach-2e, locator: "p. 162", note: "the name \"finally compact\""}
---
## Definition

A space $X$ is **Lindelöf** if every open cover of $X$ has a countable
subcover.

Equivalently, every nontrivial filter with the countable intersection
property has a cluster point. Being *hereditarily Lindelöf* (every subspace
Lindelöf) is stronger.

## Conventions

- Some authors additionally require a Lindelöf space to be regular.
- In the Russian literature the property is called "finally compact".
