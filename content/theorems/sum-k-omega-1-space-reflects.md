---
name: A summand of a $k_{\omega,1}$-space sum is a $k_{\omega,1}$-space
kind: transfer
operator: sum
clauses:
  - [~result.k-omega-1-space, arg1.k-omega-1-space]
  - [~result.k-omega-1-space, arg2.k-omega-1-space]
status: lean
lean: TopologyByExample.SatX2.kOmega_left_of_sum
lean_proof: "⟨fun h ↦ @TopologyByExample.SatX2.kOmega_left_of_sum X Y _ _ h, fun h ↦ @TopologyByExample.SatX2.kOmega_right_of_sum X Y _ _ h⟩"
---
## Statement

If $X \sqcup Y$ is a [$k_{\omega,1}$-space](../properties/k-omega-1-space.md), then so are $X$ and $Y$.

## Proof

Let $K_0 \subseteq K_1 \subseteq \cdots$ be compact sets covering $X \sqcup Y$ such that a set is closed as soon as its trace on each $K_n$ is closed. Their preimages in $X$ are compact, increasing and cover $X$. If a subset $A$ of $X$ has closed trace on each preimage, the image of $A$ in the sum has closed trace on each $K_n$, by the same clopen-piece argument as for [$k_1$-spaces](sum-k1-space-reflects.md); so the image of $A$ is closed in the sum and $A$ is closed in $X$. The argument for $Y$ is symmetric. $\blacksquare$
