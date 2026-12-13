---
name: A closed extension reflects sequentiality
kind: transfer
operator: closed-extension
clauses:
  - [~result.sequential, arg1.sequential]
status: lean
lean: TopologyByExample.ClosedExtension.sequentialSpace_of_closedExtension
lean_proof: "fun _ ↦ TopologyByExample.ClosedExtension.sequentialSpace_of_closedExtension (X := X)"
---
## Statement

If $X^+$ is [sequential](../properties/sequential.md), then so is $X$.

## Proof

Write $p$ for the added point of $X^+$, and let $F \subseteq X$ be sequentially closed in $X$. We show that $F$ is sequentially closed in $X^+$. Let $(u_n)$ be a sequence in $F$ converging to $z \in X^+$. Because $\{p\}$ is open in $X^+$ and disjoint from $F$, we cannot have $z = p$; thus $z \in X$. Since the inclusion $X \hookrightarrow X^+$ is an embedding, $(u_n)$ converges to $z$ in $X$, so $z \in F$. Because $X^+$ is sequential, $F$ is closed in $X^+$, and hence closed in $X$. $\blacksquare$
