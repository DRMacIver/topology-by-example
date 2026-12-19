---
name: Games on a family of targets and the upper Vietoris topology
kind: general
concerns:
  properties: [rothberger, omega-rothberger, k-rothberger, strategically-menger, strategically-k-menger]
status: lean
lean: TopologyByExample.CoverGames.Targets.winFor_iff_upper
---
## Statement

Let $\mathcal T$ be any family of subsets of $X$. A *target cover*
is a nonempty family of open sets with each $K\in\mathcal T$ contained
in one member. Fix whether $X$ itself is allowed as a member.
In each of countably many turns the first player presents a target cover.
The second player chooses one member per turn, or finitely many per
turn, aiming to have each target contained in some selected set.

Give $\mathcal T$ the *upper Vietoris topology*, with basic sets
$$
\Box U=\{K\in\mathcal T:K\subseteq U\}
$$
for open $U\subseteq X$. The second player can win the target game
exactly when the second player can win the ordinary open cover game
on $\mathcal T$, with the same response size and information.
This applies to the four [information rules](labelled-open-cover-games.md),
including selection from a sequence given in advance. In the ordinary
game the whole space is always allowed as a cover member.

## Proof

The boxes form a base since $\Box X=\mathcal T$ and
$\Box U\cap\Box V=\Box(U\cap V)$. Use the permitted open sets as
labels naming their boxes. Even when $X$ is forbidden, the labelled
boxes refine every proper open neighbourhood, since $\Box X$ cannot
lie in one. Covering $\mathcal T$ by boxes means exactly that each
target lies in one of the corresponding open sets. The
[labelled open cover theorem](labelled-open-cover-games.md)
therefore gives both directions. $\blacksquare$
