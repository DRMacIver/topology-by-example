---
name: Hyperconnected Baire spaces are productively Baire
kind: transfer
operator: product
clauses:
  - [~arg1.hyperconnected, ~arg1.baire, ~arg2.baire, result.baire]
exchange: true
status: lean
lean: TopologyByExample.HyperconnectedBaire.prod
lean_proof: "fun _ _ _ ↦ TopologyByExample.HyperconnectedBaire.prod"
---
## Statement

If $X$ is a [hyperconnected](../properties/hyperconnected.md) [Baire space](../properties/baire.md) and $Y$ is Baire, then their [product](../operators/product.md) is Baire.

## Proof

Let $D_n$ be dense open subsets of $X\times Y$, and let $W$ be nonempty and open. The projections of the $D_n$ onto $Y$ are dense and open. Choose $y$ in their intersection and in the projection of $W$, using the Baire property of $Y$.

At this $y$, each section $\{x:(x,y)\in D_n\}$ is nonempty and open in $X$, hence dense by hyperconnectedness. The section of $W$ is also nonempty and open. By the Baire property of $X$ choose $x$ in this section and all the others. Then $(x,y)\in W\cap\bigcap_n D_n$. $\blacksquare$
