---
name: Rothberger strategies for finite targets on filter trees
kind: general
concerns: {properties: [omega-rothberger, strategically-rothberger, lindelof]}
status: lean
lean: TopologyByExample.FilterTree.strategic_omega
---
## Statement

If every member of $\mathcal F$ has countable complement, the
second player has a winning strategy in the
[$\omega$-Rothberger game](../properties/omega-rothberger.md)
on the [filter tree](filter-tree-monotonically-normal.md).
In this game the player chooses one member of each $\omega$-cover
and must produce an $\omega$-cover.

## Proof

Assign an infinite subsequence of innings to each positive integer
$d$, partitioning the innings. On the subsequence for $d$, replace
an $\omega$-cover by the open cover of the $d$th power consisting of
$U^d$ for its members $U$. Apply the
[finite power strategy](filter-tree-strategic-powers.md) and select
the original $U$ corresponding to the chosen $U^d$. Every tuple is
covered in its assigned game, so each finite subset lies in a chosen
member. $\blacksquare$
