---
value: false
status: lean
lean: TopologyByExample.BranchRows.not_fanTightness
---
Fix a tip $x$. For each $i$ let $A_i$ consist of all points of
the rows $R_{x|n}$ with $n\ge i$. By the [closure criterion](results/closure.md)
we have $x\in\overline{A_i}$ for each $i$.

If $B_i\subseteq A_i$ is finite for each $i$, only $B_0,\ldots,B_n$
can meet $R_{x|n}$. Thus $\bigcup_i B_i$ meets each row in a finite set
and misses $x$, so its closure misses $x$ too. $\blacksquare$
