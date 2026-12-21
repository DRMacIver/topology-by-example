---
name: 'KC spaces with a $G_\delta$-diagonal are strongly KC'
kind: implication
hypotheses: [gdelta-diagonal, kc-space]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.stronglyKC_of_kc_gdelta_diagonal
---
## Statement

Every [KC](../properties/kc-space.md) space with a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md) is [strongly KC](../properties/strongly-kc.md): every countably compact subset is closed.

## Proof

Let $A \subseteq X$ be countably compact. The diagonal of the subspace $A$ is the preimage of the diagonal of $X$ under the product inclusion $A \times A \to X \times X$, so $A$ has a $G_\delta$-diagonal. By [Chaber's theorem](countably-compact-gdelta-diagonal-implies-compact.md), every countably compact space with a $G_\delta$-diagonal is compact, without any separation assumption. Thus $A$ is compact in $X$, and since $X$ is KC, $A$ is closed in $X$. $\blacksquare$
