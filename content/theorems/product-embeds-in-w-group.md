---
name: Products of two spaces embeddable in topological $W$-groups embed in topological $W$-groups
kind: transfer
operator: product
clauses:
- - ~arg1.embeds-in-w-group
  - ~arg2.embeds-in-w-group
  - result.embeds-in-w-group
status: lean
lean: TopologyByExample.EmbedsInWGroup.prod
---
## Statement

Products of two spaces embeddable in topological $W$-groups embed in topological $W$-groups.

## Proof

Take the product embedding into the product group. The latter is a [$W$-space](product-w-space.md). $\blacksquare$
