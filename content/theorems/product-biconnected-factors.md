---
name: Products of nonempty spaces reflect biconnectedness
kind: transfer
operator: product
clauses:
  - [~result.biconnected, arg1.biconnected]
  - [~result.biconnected, arg2.biconnected]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CoreProductTransfers.biconnectedSpace_of_prod_left
lean_proof: "⟨fun h ↦ @TopologyByExample.CoreProductTransfers.biconnectedSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.CoreProductTransfers.biconnectedSpace_of_prod_right X Y _ _ _ h⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is [biconnected](../properties/biconnected.md), then both $X$ and $Y$ are biconnected.

## Proof

Since $X \times Y$ is connected and both factors are nonempty, $X$ and $Y$ are connected by [the theorem on connectedness of products](product-connected.md). Suppose $X = A \cup B$ with $A$ and $B$ disjoint connected subsets of $X$. Then $A \times Y$ and $B \times Y$ are disjoint connected subsets of $X \times Y$ whose union is $X \times Y$. Because $X \times Y$ is biconnected, at least one of $A \times Y$ and $B \times Y$ has at most one point. Choosing $y_0 \in Y$ shows that the corresponding factor $A$ or $B$ has at most one point as well. Hence $X$ is biconnected. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
