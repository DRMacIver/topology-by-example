---
name: An open extension preserves the Fréchet–Urysohn property
kind: transfer
operator: open-extension
clauses:
  - [~arg1.frechet-urysohn, result.frechet-urysohn]
status: lean
lean: TopologyByExample.OpenExtension.frechetUrysohnSpace
lean_proof: "fun _ ↦ TopologyByExample.OpenExtension.frechetUrysohnSpace (X := X)"
---
## Statement

If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then so is $X^{\triangledown}$.

## Proof

Write $p$ for the added point of $X^{\triangledown}$, and let $A \subseteq X^{\triangledown}$ and $z \in \overline{A}$. If $z = p$, then $A$ is nonempty; choosing any $a \in A$, the constant sequence $(a)$ lies in $A$ and converges to $p$, because the only open neighbourhood of $p$ is $X^{\triangledown}$. If $z \in X$, then since $X$ is open in $X^{\triangledown}$, $z$ lies in the closure of $A \cap X$ in $X$. Because $X$ is Fréchet–Urysohn, there is a sequence in $A \cap X$ converging to $z$ in $X$, and the continuous inclusion $X \hookrightarrow X^{\triangledown}$ carries it to a sequence in $A$ converging to $z$ in $X^{\triangledown}$. $\blacksquare$
