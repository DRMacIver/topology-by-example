---
value: false
status: lean
lean: TopologyByExample.GapFilter.OneChoice.not_omegaChooseGroupable
lean_proof: TopologyByExample.GapFilter.OneChoice.not_omegaChooseGroupable required_pos_ch
---
Write $U_i=\{A\in\mathcal F:i\in A\}$. The cofinite sets
$\mathbb N\setminus\{i\}$ show that these open sets are proper
and distinct. Any finite collection of filter members has nonempty
intersection, so the $U_i$ form an $\omega$-cover.

Suppose a subcover is grouped into blocks $\mathcal B_j$.
For each $n$ choose a block with $j\ge n$ containing none of
$U_0,\ldots,U_{n-1}$. This is possible since the blocks are disjoint.
Choose $f(n)$ so that all indices of this block lie in $[n,f(n)]$.
Some $A\in\mathcal F$ misses $[n,f(n)]$ for arbitrarily large $n$.
Thus arbitrarily late blocks fail to cover the point $A$. $\blacksquare$
