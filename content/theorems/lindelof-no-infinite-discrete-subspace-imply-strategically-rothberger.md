---
name: 'Winning the Rothberger game when discrete subspaces are finite'
kind: implication
hypotheses: [lindelof, no-infinite-discrete-subspace]
conclusion: strategically-rothberger
status: lean
lean: TopologyByExample.CoverGames.strategic_of_noInfiniteDiscrete
---
## Statement

Every [Lindelöf space](../properties/lindelof.md) with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

Call $S\subseteq X$ a winning target if the second player can ensure
that the selected sets cover $S$, with the first player still presenting
open covers of $X$. A countable union of winning targets is a winning
target. Partition the turns into infinitely many infinite sets and play
one strategy on each, counting its turns separately.

Suppose $S$ is not a winning target. Every point of $X$ has an open
neighbourhood missing some point of $S$, for otherwise a single move
through that point would cover $S$. Take a countable subcover by such
neighbourhoods. Some member $U$ has $S\cap U$ still not a winning target.
Pick $x\in S\setminus U$. There is an open neighbourhood $V$ of $x$
for which $(S\cap U)\setminus V$ is not a winning target. Otherwise
the second player could cover $S\cap U$ by first choosing a member
containing $x$ and then following the corresponding strategy for the
remainder.

Repeat with $(S\cap U)\setminus V$ in place of $S$. At every step
$x_n\in V_n\setminus U_n$, and $x_j\in U_n\setminus V_n$ for $j>n$.
Thus $V_n\cap\bigcap_{i<n} U_i$ isolates $x_n$ in an infinite discrete
subspace, a contradiction. In particular $X$ is a winning target.
$\blacksquare$
