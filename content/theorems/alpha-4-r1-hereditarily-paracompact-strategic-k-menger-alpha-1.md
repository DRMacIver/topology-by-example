---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game in hereditarily paracompact $R_1$ spaces'
kind: implication
hypotheses: [r1, hereditarily-paracompact, alpha-4, strategically-k-menger]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_paracompact_game
lean_proof: >-
  @TopologyByExample.Alpha.one_of_paracompact_game X t h1 h2 h3 h4
---
## Statement

A [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$R_1$](../properties/r1.md) space with [$\alpha_4$](../properties/alpha-4.md)
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

It suffices to [check closed separable subspaces](alpha-closed-separable-test.md).
Each such subspace $C$ is
[hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md)
and inherits $R_1$ and $\alpha_4$. It also inherits the winning
strategy. Lift each open set played on $C$ by adjoining the
complement of $C$. These lifts form a $k$-cover because the
intersection of a compact set with $C$ is compact. Restrict the
strategy's replies back to $C$. They cover every compact subset of
$C$ in the required sense, since it is compact in the whole space.
Now use the [hereditarily Lindelöf case](alpha-4-r1-hereditarily-lindelof-strategic-k-menger-alpha-1.md).
$\blacksquare$
