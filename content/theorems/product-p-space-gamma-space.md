---
name: The γ property and a Lindelöf P-space factor
kind: transfer
operator: product
clauses:
  - [~arg1.gamma-space, ~arg2.p-space, ~arg2.lindelof, result.gamma-space]
exchange: true
lean_proof: >-
  fun h _ _ ↦ TopologyByExample.SelectionPrinciples.OmegaGamma.prod_pSpace h TopologyByExample.PSpace.omegaGamma
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.prod_pSpace
---
## Statement

Let $X$ have [the Gerlits–Nagy γ property](../properties/gamma-space.md) and let $Y$ be a
[Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md).
Then $X\times Y$ has the Gerlits–Nagy γ property. The same holds with the factors exchanged.

## Proof

Let $\mathcal U$ be an open $\omega$-cover of $X\times Y$.
For fixed finite $G\subseteq Y$ and each finite $F\subseteq X$, some member
contains $F\times G$, hence contains an open rectangle $V_F\times W_F$
around it by the tube lemma. The [δ property](gerlits-nagy-delta.md)
makes $X$ [ω-Lindelöf](gerlits-nagy-delta-omega-lindelof.md).
Thus countably many $V_F$
still catch every finite subset in one member. If a first side is all of $X$,
that one suffices. Intersect the corresponding $W_F$ to get an open
neighbourhood $W_G$ of $G$.

If some $W_G$ equals $Y$, take $G_n=G$ for all $n$. Otherwise the
$W_G$ form an $\omega$-cover. By the [γ property of $Y$](lindelof-p-space-implies-gamma-space.md),
choose distinct members $W_{G_n}$ of a $\gamma$-subcover. In either case
each point of $Y$ lies in all sufficiently late $W_{G_n}$.
For each $n$ the first sides retained for $G_n$ catch every finite subset
of $X$. Use [labelled diagonal selection](gamma-indexed-open-families.md)
to choose one such side $V_n$ per row, eventually covering each point of $X$.
A member of $\mathcal U$ containing $V_n\times W_{G_n}$ then eventually
covers each point of the product. No proper member can recur infinitely
often, so the selected sets form a $\gamma$-cover. $\blacksquare$
