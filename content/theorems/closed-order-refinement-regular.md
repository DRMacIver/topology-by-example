---
name: Closed order refinements preserve regularity
kind: general
status: lean
lean: TopologyByExample.OrderRefinement.regularSpace
references:
  - {source: todorcevic-1989-partition, locator: 'p. 3, Lemma 0.1'}
---
## Statement

Let $(X, \tau)$ be a [regular](../properties/regular.md) space, and let $R$ be a reflexive transitive relation on $X$ whose graph is closed in $(X, \tau) \times (X, \tau)$. Then the [order refinement](order-refinement-character.md) $(X, \tau_R)$ is regular.

## Proof

For each $x \in X$, the initial set $I_x = \{y \in X : y R x\}$ is closed in $\tau$, being the preimage of the closed graph of $R$ under the continuous map $y \mapsto (y, x)$. By definition of the order refinement, $I_x$ is open in $\tau_R$, and it remains closed in $\tau_R$ because $\tau_R$ is finer than $\tau$.

Let $U$ be a $\tau_R$-neighbourhood of $x \in X$. By the [neighbourhood description of $\tau_R$](order-refinement-character.md), there is a $\tau$-neighbourhood $V$ of $x$ with $V \cap I_x \subseteq U$. Since $(X, \tau)$ is regular, there is a $\tau$-closed $\tau$-neighbourhood $K$ of $x$ with $K \subseteq V$. Because $\tau_R$ is finer than $\tau$ and $I_x$ is $\tau_R$-clopen and contains $x$, the set $K \cap I_x$ is a $\tau_R$-closed $\tau_R$-neighbourhood of $x$ contained in $U$. Thus $(X, \tau_R)$ is regular. $\blacksquare$
