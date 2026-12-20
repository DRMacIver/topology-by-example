---
name: A Markov summand preserves the prescribed observations
kind: general
status: lean
lean: TopologyByExample.CoverGames.Rule.sum_guard
concerns:
  operators: [sum]
  properties: [markov-k-menger, markov-k-rothberger, hemicompact, omega-menger, k-menger]
---
## Statement

Use finite or compact targets and either single or finite responses.
Suppose that on $Y$ the second player wins with only the inning number
and current cover. Then on $X\sqcup Y$ the second player wins for
exactly the [observation rules](scheduled-upper-vietoris.md) that work
on $X$.

## Proof

Use the [description by upper spaces](target-games-sum.md).
Write $A=\mathcal T(X)$ and $B=\mathcal T(Y)$. Each finite set of
points in either space has a common specialization, namely the union of
the corresponding targets. Every neighbourhood of this union contains
all those points.

*From $X$ to the sum.* In $A$ we can arrange that the rule covers
every point arbitrarily late. Indeed, in a winning play on proper
covers, take a missed point from each of the finitely many open sets
chosen before inning $n$. Adjoin the desired point and form the common
specialization. A selected open set containing it covers the desired
point and can occur only at or after $n$. To handle covers containing
the whole space, simulate the rule on a fixed proper cover at such
turns and actually reply with the whole space. If no proper cover
exists, always choose the whole space.

In $B$ take a sequence of [one-turn regions](markov-product-regions.md)
covering $B$ and replace them by their initial unions $E_n$. Finite
choices still suffice for each finite union in the finite game. In
the single-choice game each region $D$ has a point whose every open
neighbourhood contains $D$. Otherwise open sets missing part of $D$
would form a cover. For finitely many regions take a common specialization
of their witnessing points. Any cover member containing it covers all
those regions.

At turn $n$ offer in $A$ all open $U$ for which $U\times E_n$ can be
covered by an allowed reply to the given product cover. These sets
cover $A$ by the [rectangle argument](markov-product-regions.md).
Apply the rule with arbitrarily late hits and return fixed witnessing
replies for its choices. For $(a,b)$ choose $n$ with $b\in E_n$.
A hit on $a$ at or after $n$ covers $(a,b)$. All simulated offers
depend only on the turn and the current cover.

*From the sum to $X$.* Project $A\times B$ onto $A$. This map is onto
since $B$ contains the empty target. Pull back offers and lift the
selected sets using the current offer. $\blacksquare$
