---
name: Reaping and the covering number of category
kind: general
status: lean
lean: TopologyByExample.Forcing.millerPrinciples_meagreCoveringNumber
axiom_implication:
  hypothesis: miller-principles
  conclusion: meagre-covering-aleph-one
---
## Statement

The [reaping, grouping and simultaneous approximation principles](../axioms/miller-principles.md) imply [$\operatorname{cov}(\mathcal M)=\aleph_1$](../axioms/meagre-covering-aleph-one.md).

## Proof

Only reaping is needed. Take a family $\mathcal R$ of at most $\aleph_1$ infinite subsets of $\mathbb N$ such that for every $E\subseteq\mathbb N$ some $A\in\mathcal R$ lies inside $E$ or misses $E$.

For each $A\in\mathcal R$ let $F_A$ consist of the points of Cantor space that are constant on $A$. This set is closed. It is nowhere dense since in any basic open set we can prescribe different values at two previously unrestricted coordinates in $A$. Applying reaping to the set of ones of each point shows that the $F_A$ cover Cantor space.

Pass to a [dense copy of Baire space](crowded-polish-baire-embedding.md) in Cantor space. The traces of the $F_A$ are still nowhere dense by density. Thus $\operatorname{cov}(\mathcal M)\le\aleph_1$, and the Baire category theorem gives equality. $\blacksquare$
