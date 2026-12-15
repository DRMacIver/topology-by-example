---
name: A space that is ω-Rothberger is Rothberger
kind: implication
hypotheses:
- omega-rothberger
conclusion: rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.k13_4
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_4 _ _ h1 hn)
---
## Statement

If a space $X$ [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is Rothberger](../properties/rothberger.md).

## Proof

Let $(\mathcal U_i)_{i\in\mathbb N}$ be a sequence of nonempty open covers
of $X$. Partition $\mathbb N$ into disjoint infinite sets $I_0,I_1,\dots$.
For each $n$ let $\mathcal V_n$ consist of the unions
$$
\bigcup_{i\in J}U_i,\qquad J\subseteq I_n\text{ finite},\quad U_i\in\mathcal U_i.
$$
Every finite subset of $X$ lies in one such union. Assign its points
distinct indices in $I_n$ and choose from each corresponding cover a
member containing the assigned point.

If some such union equals $X$, use the choices in that union and choose
arbitrarily at the remaining indices. Otherwise the $\mathcal V_n$ are
$\omega$-covers, so choose one union from each to form an $\omega$-cover.
For each chosen union fix a representation as above and use the
corresponding choices $U_i$. These choices are compatible since the
$I_n$ are disjoint. They already cover $X$ since every singleton lies
in a chosen union. Choose arbitrarily from each unused cover. $\blacksquare$
