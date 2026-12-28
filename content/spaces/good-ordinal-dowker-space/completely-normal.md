---
value: false
status: lean
lean: TopologyByExample.GoodDowker.not_completelyNormalSpace
lean_proof: by exact TopologyByExample.GoodDowker.not_completelyNormalSpace _ _
---
## Proof

Choose disjoint stationary subsets $H,K$ of $L_1$ by the stationary
splitting theorem. They are separated sets since $L_1$ is
[discrete](sigma-discrete.md).

Every open neighbourhood $U$ of $H$ meets $L_0$ uncountably. Otherwise
bound $U\cap L_0$ by an ordinal $\gamma$ and apply
[club guessing](../../axioms/club-guessing-star.md) to $L_0$. Some point
of $H$ above $\gamma$ has a ladder meeting $L_0$ cofinally. Its retained
pieces force a point of $U\cap L_0$ above $\gamma$.

Applying club guessing again, this time to $U\cap L_0$, gives a point of
$K$ in the closure of $U$. Thus $H$ and $K$ have no disjoint open
neighbourhoods. $\blacksquare$
