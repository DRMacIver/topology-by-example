---
name: 'The partial transversal dichotomy in strategically $k$-Menger hereditarily Lindelöf $R_1$ spaces'
kind: implication
hypotheses: [r1, hereditarily-lindelof, strategically-k-menger]
conclusion: partial-transversal-dichotomy
status: lean
lean: TopologyByExample.Alpha.Transversal.strategic_lindelof
lean_proof: "(TopologyByExample.Alpha.Transversal.strategic_lindelof h3).2"
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[$R_1$](../properties/r1.md) space which is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[Hausdorff](kolmogorov-quotient-r1.md) and
[hereditarily Lindelöf](kolmogorov-quotient-hereditarily-lindelof.md).
It thus has [$G_\delta$ points](t2-hereditarily-lindelof-implies-gdelta-points.md)
and hence [countable closed pseudocharacter](lindelof-t2-gdelta-points-imply-countable-closed-pseudocharacter.md).

The [game](transversal-game-subspaces.md) gives a family covering
convergence on countable sets in the original space. Each member is
[first countable by the quotient test](transversal-relative-quotient.md).
A countable local base is a $cs^*$-network, so the
[network test on this family](transversal-subspace-networks.md)
gives the partial dichotomy. $\blacksquare$
