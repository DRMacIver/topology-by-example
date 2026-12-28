---
name: Products of Alster spaces
kind: transfer
operator: product
clauses:
  - [~arg1.alster, ~arg2.alster, result.alster]
lean_proof: >-
  TopologyByExample.Alster.prod
status: lean
lean: TopologyByExample.Alster.prod
---
## Statement

The [product](../operators/product.md) of two [Alster](../properties/alster.md) spaces is Alster.

## Proof

Apply the [filter criterion](alster-filter-criterion.md) to a proper
countably complete filter on $X\times Y$. Refine first along the projection
to $X$ and then along the projection to $Y$, as in the
[proof of productive Lindelöfness](alster-implies-productively-lindelof.md).
This gives a proper countably complete filter containing all products of
neighbourhoods of compact sets $K\subseteq X$ and $L\subseteq Y$ obtained
in the two steps. By the tube lemma each neighbourhood of $K\times L$
contains such a product. Thus $K\times L$ is the required compact set. $\blacksquare$
