---
name: An open extension reflects the Fréchet–Urysohn property
kind: transfer
operator: open-extension
clauses:
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
status: lean
lean: TopologyByExample.openExtension_frechetUrysohn_reflects
---
## Statement

If $X^{\triangledown}$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then so is $X$.

## Proof

Let $A \subseteq X$ and $x \in \overline{A}$ in $X$. Because the canonical inclusion $X \hookrightarrow X^{\triangledown}$ is an open embedding, $x$ lies in the closure of $A$ inside $X^{\triangledown}$. By the Fréchet–Urysohn property of $X^{\triangledown}$, there is a sequence in $A$ converging to $x$ in $X^{\triangledown}$, which also converges to $x$ in the subspace $X$. $\blacksquare$
