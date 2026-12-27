---
name: Countable tests on a strategically Rothberger space
kind: general
concerns: {properties: [strategically-rothberger]}
status: lean
lean: TopologyByExample.CoverGames.Wins.countable_tests
---
## Statement

Let $X$ be [strategically Rothberger](../properties/strategically-rothberger.md)
and let $\mathcal B$ be a countable family of open subsets of $X$. There is a
countable set $D\subseteq X$ such that for each $x\in X$ some $d\in D$ satisfies
$$
\forall B\in\mathcal B,\qquad d\in B\Longrightarrow x\in B.
$$

## Proof

Assume $X$ is nonempty and fix a winning strategy. After any finite history
$p$ there is a point $d_p$ such that for every $B\in\mathcal B$ containing
$d_p$, some open cover elicits a response contained in $B$. Otherwise,
choose for each point a member of $\mathcal B$ containing it for which no
such cover exists. The chosen sets form an open cover. The response to
this cover is itself one of the chosen sets, a contradiction.

Start with the empty history. From each history $p$ already reached and
each $B\in\mathcal B$ containing $d_p$, take one more step by playing a
cover as above. There are only countably many histories in this tree.
Take their points $d_p$ for $D$.

For any $x\in X$, some history $p$ in the tree has the property that all
allowed next moves give responses containing $x$. Otherwise one could
keep playing moves whose responses miss $x$, defeating the strategy.
For each $B\in\mathcal B$ containing $d_p$, the corresponding response
contains $x$ and lies in $B$. $\blacksquare$
