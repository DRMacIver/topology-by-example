---
name: 'Weak bases from the $k$-Menger game in hereditarily Lindelöf $R_1$ spaces'
kind: implication
hypotheses: [r1, hereditarily-lindelof, alpha-4, sequential, strategically-k-menger]
conclusion: weakly-first-countable
status: lean
lean: TopologyByExample.CoverGames.weak_of_hereditarilyLindelof
lean_proof: "@TopologyByExample.CoverGames.weak_of_hereditarilyLindelof X t h1 h2 h3 h4 h5"
---
## Statement

Every [sequential](../properties/sequential.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[$R_1$](../properties/r1.md) space with
[$\alpha_4$](../properties/alpha-4.md) which is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
is [weakly first countable](../properties/weakly-first-countable.md).

## Proof

As in the [proof of $\alpha_1$](alpha-4-r1-hereditarily-lindelof-strategic-k-menger-alpha-1.md),
the Kolmogorov quotient has countable closed pseudocharacter,
$\alpha_4$ and a winning strategy in the $k$-Menger game. It is also
[sequential](kolmogorov-quotient-sequential.md).
The [sequential game theorem](alpha-4-strategic-k-menger-sequential-weak-base.md)
gives a countable weak base at each point of the quotient, and
[weak first countability lifts](kolmogorov-quotient-weakly-first-countable.md).
$\blacksquare$
