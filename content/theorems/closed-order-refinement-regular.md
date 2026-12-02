---
name: Closed order refinements preserve regularity
kind: general
status: lean
lean: TopologyByExample.OrderRefinement.regularSpace
references:
  - {source: todorcevic-1989-partition, locator: 'p. 3, Lemma 0.1'}
---
## Statement

Let $(X,\tau)$ be regular, and let $R$ be a reflexive transitive relation
whose graph is closed in $(X,\tau)\times(X,\tau)$.
The [order refinement](order-refinement-character.md) $(X,\tau_R)$ is regular.

## Proof

The initial set $I_x$ is closed in $\tau$, since it is the inverse image
of the graph of $R$ under $y\mapsto(y,x)$. It is open in $\tau_R$ by
definition, and remains closed because $\tau_R$ is finer than $\tau$.

Let $U$ be a $\tau_R$-neighbourhood of $x$. The neighbourhood description
of the order refinement gives a $\tau$-neighbourhood $V$ of $x$ with
$V\cap I_x\subseteq U$. Regularity in $\tau$ gives a closed
$\tau$-neighbourhood $K$ of $x$ contained in $V$. Then $K\cap I_x$ is a
closed $\tau_R$-neighbourhood of $x$ contained in $U$. These closed
neighbourhoods prove regularity. $\blacksquare$
