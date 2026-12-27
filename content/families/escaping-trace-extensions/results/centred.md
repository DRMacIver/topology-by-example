---
name: 'A common closure point from avoidance'
order: 31
status: lean
lean: TopologyByExample.EscapingTraces.Data.centered
---
## Statement

Let $W_n(x)$ witness [avoidance](avoidance.md). Suppose the
sets $B_n\in\mathcal B$ have the finite intersection property,
and for each $n$ there is some $x$ with $B_n\subseteq W_n(x)$.
Then $\bigcap_n\overline{B_n}^{\,X}\ne\varnothing$.

## Proof

For each $k$, the intersection of $B_0,\ldots,B_k$ contains a
nonempty basic open. Its trace is infinite and almost contained
in every $A_{B_j}$ for $j\le k$. Thus one can choose strictly
increasing integers $r_k\in\bigcap_{j\le k} A_{B_j}$.

Some $F_i$ contains infinitely many $r_k$. For each $n$ the
set $F_i\cap A_{B_n}$ is then infinite, forcing $B_n\in p_i$.
This ultrafilter contains a $W_n(x)$ at every level, so $i$ cannot
escape. Since $F_i$ is infinite, $p_i$ converges in $X$.
Every neighbourhood of a limit meets each $B_n$. $\blacksquare$
