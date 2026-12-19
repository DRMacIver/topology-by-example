---
value: true
status: lean
lean: TopologyByExample.UltraHeights.alphaOne
---
Suppose $S_n$ converges to $p=(x,t)$ for each $n$. Then $S_n\cup\{p\}$
is compact, so it [projects to a finite set](results/finite-projection.md)
in $H$. Since $H$ is Hausdorff, all but finitely many points of $S_n$
lie over $x$.

From $S_n$ retain just the points over $x$ at heights less than
$t+1/(n+1)$. Only finitely many points are lost from each $S_n$.
The union of the retained sets converges to $p$. Indeed, any
neighbourhood of $p$ includes all points over $x$ below some height
$a>t$, so it contains all the retained sets from some stage onwards
and misses just finitely many points of each earlier set. $\blacksquare$
