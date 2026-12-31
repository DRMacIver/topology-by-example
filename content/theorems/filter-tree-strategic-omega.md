---
name: 'The second player wins the $\omega$-Rothberger game on filter trees of cocountable sets'
kind: general
concerns: {properties: [omega-rothberger, strategically-rothberger, lindelof]}
status: lean
lean: TopologyByExample.FilterTree.strategic_omega
---
## Statement

Let every member of $\mathcal F$ have countable complement, and let $X$ be
the [filter tree](filter-tree-monotonically-normal.md) of $\mathcal F$. On
each turn $n\in\mathbb N$ the first player presents an
[$\omega$-cover](../properties/omega-rothberger.md) of $X$ and the second
player selects one member of it. The second player wins if the selected
sets together form an $\omega$-cover.

The second player has a winning strategy in this game.

## Proof

Assign an infinite subsequence of innings to each positive integer
$d$, partitioning the innings. On the subsequence for $d$, replace
an $\omega$-cover by the open cover of the $d$th power consisting of
$U^d$ for its members $U$. Apply the
[finite power strategy](filter-tree-strategic-powers.md) and select
the original $U$ corresponding to the chosen $U^d$. Every tuple is
covered in its assigned game, so each finite subset lies in a chosen
member. $\blacksquare$
