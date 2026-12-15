---
name: A summand of a locally orderable sum is locally orderable
kind: transfer
operator: sum
clauses:
  - [~result.locally-orderable, arg1.locally-orderable]
  - [~result.locally-orderable, arg2.locally-orderable]
status: lean
lean: TopologyByExample.SatX2.locallyOrderable_left_of_sum
lean_proof: "⟨fun h ↦ @TopologyByExample.SatX2.locallyOrderable_left_of_sum X Y _ _ h, fun h ↦ @TopologyByExample.SatX2.locallyOrderable_right_of_sum X Y _ _ h⟩"
---
## Statement

If $X \sqcup Y$ is [locally orderable](../properties/locally-orderable.md), then so are $X$ and $Y$.

## Proof

Let $x \in X$ and let $N$ be a neighbourhood of $x$ in $X \sqcup Y$ whose subspace topology is the order topology of a linear order. The set $N \cap X$ is open in $N$ and contains $x$. In a linearly ordered topological space the convex component of $x$ in an open set containing $x$ is again a neighbourhood of $x$, and a convex subset of a linearly ordered space carries the order topology of the induced order. So there is a convex neighbourhood $C$ of $x$ in $N$ with $C \subseteq N \cap X$, and $C$ has the order topology. Since $X$ is open in the sum, $C$ is a neighbourhood of $x$ in $X$, with the same topology as a subspace of $X$. The argument for $Y$ is symmetric. $\blacksquare$
