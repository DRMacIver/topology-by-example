---
name: 'Hemicompact $W$-spaces are weakly locally compact'
kind: implication
hypotheses: [w-space, hemicompact]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.SatA.wSpace_hemicompact_weaklyLocallyCompact
---
## Statement

Every hemicompact $W$-space is weakly locally compact. No separation axiom is assumed.

## Proof

Let $X$ be a hemicompact $W$-space, with compact sets $K_1, K_2, \ldots$ such that every compact subset
lies in some $K_n$, and let $x \in X$. Fix a winning strategy for the neighbourhood player in Gruenhage's
game at $x$. Suppose that $x$ has no compact neighbourhood. Then no $K_n$ is a neighbourhood of $x$, so
whatever neighbourhood $U$ of $x$ the strategy plays in round $n$, the set $U \setminus K_n$ is nonempty.
Let the second player answer in round $n$ with a point $y_n \in U \setminus K_n$. The strategy wins, so
$y_n \to x$. A convergent sequence together with its limit is compact: an open set containing $x$
contains all but finitely many of the $y_n$. Hence $\{x\} \cup \{y_n : n \ge 1\}$ lies in some $K_m$,
contradicting $y_m \notin K_m$. $\blacksquare$
