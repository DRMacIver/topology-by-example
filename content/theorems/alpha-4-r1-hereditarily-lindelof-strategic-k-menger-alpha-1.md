---
name: 'The $k$-Menger game and $\alpha_1$ in hereditarily Lindelöf $R_1$ spaces'
kind: implication
hypotheses: [r1, hereditarily-lindelof, alpha-4, strategically-k-menger]
conclusion: alpha-1
status: lean
lean: TopologyByExample.CoverGames.alphaOne_of_hereditarilyLindelof
lean_proof: "@TopologyByExample.CoverGames.alphaOne_of_hereditarilyLindelof X t h1 h2 h3 h4"
---
## Statement

In a [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[$R_1$](../properties/r1.md) space which is
[strategically $k$-Menger](../properties/strategically-k-menger.md),
[$\alpha_4$](../properties/alpha-4.md) implies
[$\alpha_1$](../properties/alpha-1.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[Hausdorff](kolmogorov-quotient-r1.md) and
[hereditarily Lindelöf](kolmogorov-quotient-hereditarily-lindelof.md).
It therefore has [$G_\delta$ points](t2-hereditarily-lindelof-implies-gdelta-points.md)
and hence [countable closed pseudocharacter](lindelof-t2-gdelta-points-imply-countable-closed-pseudocharacter.md).
It retains [$\alpha_4$](kolmogorov-quotient-alpha-4.md) and the
[winning strategy](kolmogorov-quotient-strategically-k-menger.md).
The [game theorem](alpha-4-strategic-k-menger-implies-alpha-1.md)
gives $\alpha_1$ in the quotient, which
[lifts to the original space](kolmogorov-quotient-alpha-1.md).
$\blacksquare$
