---
name: 'An $\alpha_3$ factor preserves $\alpha_4$'
kind: transfer
operator: product
clauses:
  - [~arg1.alpha-3, ~arg2.alpha-4, result.alpha-4]
exchange: true
status: lean
lean: TopologyByExample.Alpha.three_four_prod
---
## Statement

The product of an [$\alpha_3$](../properties/alpha-3.md) space and an
[$\alpha_4$](../properties/alpha-4.md) space has $\alpha_4$, in either
order.

## Proof

Let $X$ have $\alpha_3$ and $Y$ have $\alpha_4$. Given countably
infinite sets $S_n$ converging to $(x,y)$, apply the first step of the
[$\alpha_3$ product argument](product-alpha-3.md). We obtain infinite
subsets $T_n\subseteq S_n$ for infinitely many indices, with only
finitely many points of their union outside $U\times Y$ for every
neighbourhood $U$ of $x$.

If infinitely many $T_n$ have finite second projection, use those
indices and keep the points whose second coordinate belongs to every
neighbourhood of $y$. Each of these sets loses only finitely many
points, and their remaining union converges to $(x,y)$.

Otherwise take the sets with infinite second projection and thin
them to infinite subsets with all second coordinates distinct across
the family. Apply $\alpha_4$ to these projections. Each point of
the resulting countably infinite set lifts to exactly one chosen point.
These lifts meet infinitely many $S_n$ and converge to $(x,y)$ by
the two coordinate conditions. The coordinate exchange is a
homeomorphism. $\blacksquare$
