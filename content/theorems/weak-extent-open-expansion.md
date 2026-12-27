---
name: 'Weak extent and open expansions of closed discrete sets'
kind: general
concerns:
  properties: [strongly-star-lindelof, countable-extent]
status: lean
lean: TopologyByExample.Cardinals.mk_le_weakExtent_of_markers
---
## Statement

Let $\kappa$ be the least infinite cardinal such that every open cover
of a space $X$ admits a set of at most $\kappa$ points with full
[star](../properties/strongly-star-lindelof.md). Let $D$ be a closed
discrete set and choose open sets $U_d$ with $U_d\cap D=\{d\}$.
If each point belongs to at most $\kappa$ of the sets $U_d$, then
$|D|\leq\kappa$. In particular this holds for a point-countable choice
of the $U_d$.

## Proof

Use the cover consisting of $X\setminus D$ and the $U_d$. Take a set
$A$ of at most $\kappa$ points whose star is $X$. Since $U_d$ is the
only cover member through $d$, it meets $A$. Therefore
$$
D=\bigcup_{x\in A}\{d\in D:x\in U_d\},
$$
a union of at most $\kappa$ sets of size at most $\kappa$. $\blacksquare$
