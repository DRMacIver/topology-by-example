---
name: 'Transversal dichotomies from the $k$-Menger game and a monotonically normal image'
kind: general
concerns:
  properties: [strategically-k-menger, monotonically-normal, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.AlphaMonotone.transversal_of_injection
---
## Statement

Let $X$ be [strategically $k$-Menger](../properties/strategically-k-menger.md).
If there is a continuous injection $f:X\to Y$ into a
[monotonically normal](../properties/monotonically-normal.md) space, then
$X$ satisfies the [full](../properties/full-transversal-dichotomy.md)
and [partial](../properties/partial-transversal-dichotomy.md) transversal
dichotomies.

## Proof

*Closed separable subspaces.* These
[cover convergence on countable sets](transversal-full-subspaces.md),
since the closure of a countable set is separable. On a closed
separable subspace $C$ the second player still has a winning strategy.
Enlarge each member of a $k$-cover of $C$ by $X\setminus C$. This is
a $k$-cover of $X$, since $K\cap C$ is compact for every compact
$K\subseteq X$. Restrict the replies to $C$. Every compact subset of
$C$ is compact in $X$, so the strategy wins.

*Isolating a point.* The image $f(C)$ is separable and
[monotonically normal](subspace-monotonically-normal.md). It has the
[countable chain condition](separable-implies-countable-chain-condition.md)
and hence is [hereditarily Lindelöf](monotonically-normal-countable-chain-condition-imply-hereditarily-lindelof.md).
Write $F=f(C)$ and let $\mu$ witness monotone normality. For $z\in F$
and $y\ne z$ in $F$, the open neighbourhoods
$\mu(z,F\setminus\{y\})$ and $\mu(y,F\setminus\{z\})$ are disjoint.
Countably many of the latter cover $F\setminus\{z\}$. The closures
of the corresponding neighbourhoods of $z$ therefore intersect in
$\{z\}$. Thus $F$ has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md),
which [pulls back along the continuous injection](continuous-injections-countable-closed-pseudocharacter.md)
$f|_C:C\to F$.

*Conclusion.* The [full](countable-closed-pseudocharacter-strategically-k-menger-implies-full-transversal-dichotomy.md)
and [partial](countable-closed-pseudocharacter-strategically-k-menger-implies-partial-transversal-dichotomy.md)
dichotomies follow on $C$. Apply the respective subspace tests for
[full](transversal-full-subspaces.md) and [partial](transversal-partial-subspaces.md)
transversals. $\blacksquare$
