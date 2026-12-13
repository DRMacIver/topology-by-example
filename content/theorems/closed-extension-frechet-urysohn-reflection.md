---
name: A closed extension reflects the Fréchet–Urysohn property
kind: transfer
operator: closed-extension
clauses:
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
status: lean
lean: TopologyByExample.ClosedExtension.frechetUrysohnSpace_of_closedExtension
lean_proof: "fun _ ↦ TopologyByExample.ClosedExtension.frechetUrysohnSpace_of_closedExtension (X := X)"
---
## Statement

If $X^+$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then so is $X$.

## Proof

Let $A \subseteq X$ and $x \in \overline{A}$ in $X$. Then $x \in \overline{A}$ in $X^+$, so because $X^+$ is Fréchet–Urysohn, there is a sequence in $A$ converging to $x$ in $X^+$. Since the inclusion $X \hookrightarrow X^+$ is an embedding, this sequence also converges to $x$ in $X$. $\blacksquare$
