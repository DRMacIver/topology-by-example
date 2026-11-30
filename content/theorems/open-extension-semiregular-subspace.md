---
name: If an open extension is semiregular, so is the space
kind: transfer
operator: open-extension
clauses:
  - [~result.semiregular, arg1.semiregular]
status: lean
lean: TopologyByExample.OpenExtension.semiregularSpace_of_semiregularSpace
lean_proof: "fun _ ↦ TopologyByExample.OpenExtension.semiregularSpace_of_semiregularSpace"
---
## Statement

If $X^{\triangledown}$ is [semiregular](../properties/semiregular.md), then $X$ is semiregular.

## Proof

By the theorem that [$X$ is an open subspace of $X^{\triangledown}$](open-extension-open-subspace.md), $X$ is open in $X^{\triangledown}$. Write $\operatorname{int}$ and $\operatorname{cl}$ for interior and closure in $X^{\triangledown}$. Since $X$ is open, the closure in $X$ of a set $A \subseteq X$ is $X \cap \operatorname{cl} A$, and the interior in $X$ of $X \cap C$ is $X \cap \operatorname{int} C$ for every $C \subseteq X^{\triangledown}$.

Let $x \in X$ and $U \subseteq X$ an open set containing $x$. Since $U$ is open in $X^{\triangledown}$, there is a regular open set $R$ of $X^{\triangledown}$ with $x \in R \subseteq U$. The interior in $X$ of the closure in $X$ of $R$ is $X \cap \operatorname{int} \operatorname{cl} R = X \cap R = R$. So $R$ is regular open in $X$, and the regular open sets of $X$ form a base. $\blacksquare$
