---
name: Fréchet–Urysohn spaces are sequential
kind: implication
hypotheses: [frechet-urysohn]
conclusion: sequential
status: lean
lean: instance
cross_ids:
  pi-base: [T000184]
---
## Statement

Every [Fréchet–Urysohn](../properties/frechet-urysohn.md) space is
[sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed and $x \in \overline{A}$. Some sequence in $A$
converges to $x$, so $x \in A$. Hence $\overline{A} = A$ and $A$ is closed.
$\blacksquare$
