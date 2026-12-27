---
name: 'A nowhere dense union of frontiers'
order: 38
status: lean
lean: TopologyByExample.ThinDeletion.shells
when: [crowded, polish]
---
## Statement

In a crowded Polish space $X$ each point $x$ has a sequence of
open neighbourhoods $V_n$ with $\bigcap_n V_n=\{x\}$ such that
the union of their frontiers is nowhere dense.

## Proof

For a decreasing neighbourhood base $U_n$ at $x$, choose
$V_n$ with $x\in V_n\subseteq\overline{V_n}\subseteq U_n$.
The union $E=\bigcup_n\partial V_n$ has closure contained in
$E\cup\{x\}$. Indeed, any point outside the latter set has
a neighbourhood disjoint from a neighbourhood of $x$, so it
meets only finitely many of the frontiers and can be shrunk
to miss these closed sets as well. Each frontier of an open
set is nowhere dense, as is $\{x\}$. The Baire theorem
therefore gives empty interior for the closure of $E$. $\blacksquare$
