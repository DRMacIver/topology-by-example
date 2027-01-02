---
name: 'The partial transversal dichotomy in strategically $k$-Menger hereditarily paracompact $R_1$ spaces'
kind: implication
hypotheses: [r1, hereditarily-paracompact, strategically-k-menger]
conclusion: partial-transversal-dichotomy
status: lean
lean: TopologyByExample.Alpha.Transversal.strategic_hereditarilyParacompact
lean_proof: "(TopologyByExample.Alpha.Transversal.strategic_hereditarilyParacompact h3).2"
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$R_1$](../properties/r1.md) space which is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

Let $(S_i)_{i\in\mathbb N}$ be pairwise disjoint countably infinite
sets converging to $x$. Put $C=\overline{\{x\}\cup\bigcup_i S_i}$.
This closed separable subspace is $R_1$ and hereditarily
paracompact, hence [hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).

It inherits the winning strategy. Lift each open set played in $C$
by adjoining the complement of $C$. The result is open in $X$ and stays
proper since its trace on $C$ is the original set. A $k$-cover of $C$ lifts to a $k$-cover of $X$, since every
compact subset of $X$ meets $C$ in a compact set. Restricting the
replies of the strategy to $C$ works because a compact subset of
$C$ is compact in $X$.

Now apply the [hereditarily Lindelöf case](r1-hereditarily-lindelof-game-partial-transversal.md).
The two alternatives for the given rows are unchanged on passing
to $C$. All transversals lie in $C$, and a converging set in
$X$ may be restricted to the union of the rows. $\blacksquare$
