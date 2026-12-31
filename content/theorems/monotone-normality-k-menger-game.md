---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game and a monotonically normal image'
kind: general
concerns:
  properties: [monotonically-normal, alpha-4, strategically-k-menger, alpha-1]
status: lean
lean: TopologyByExample.AlphaMonotone.game_of_injection
---
## Statement

Suppose $Y$ admits a continuous injection into a
[monotonically normal](../properties/monotonically-normal.md)
space. If $Y$ is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md), then $Y$ has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

By the [closed separable test](alpha-closed-separable-test.md),
it suffices to prove $\alpha_1$ for each closed separable subspace
$C$ of $Y$. Such a $C$ inherits $\alpha_4$.

*The game on $C$.* Enlarge each member of a $k$-cover of $C$ by
$Y\setminus C$. These are proper open subsets of $Y$. They form a
$k$-cover because every compact subset of $Y$ meets the closed
subspace $C$ in a compact subset. Apply the winning strategy on
$Y$ to these enlarged covers and restrict the replies to $C$.
Every compact subset of $C$ is compact in $Y$, so the replies
win on $C$.

*Isolating points.* The image $Z$ of $C$ is separable and
[monotonically normal](subspace-monotonically-normal.md).
By the [countable chain condition](separable-implies-countable-chain-condition.md)
it is [hereditarily Lindelöf](monotonically-normal-countable-chain-condition-imply-hereditarily-lindelof.md).
For $z\in Z$ separate each other point from $z$ by disjoint open
sets. Countably many of the neighbourhoods of the other points
cover $Z\setminus\{z\}$. The closures of the corresponding
neighbourhoods of $z$ therefore intersect in $\{z\}$. Their
preimages are closed neighbourhoods intersecting in a singleton
by injectivity. Taking interiors yields
[countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
on $C$.

The [game argument](alpha-4-strategic-k-menger-implies-alpha-1.md)
now gives $\alpha_1$ on $C$. $\blacksquare$
