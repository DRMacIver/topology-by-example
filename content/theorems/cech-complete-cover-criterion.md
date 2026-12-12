---
name: The cover criterion for Čech completeness
kind: general
concerns: {properties: [cech-complete, tychonoff-space, compact, t2]}
status: lean
lean: TopologyByExample.cechComplete_iff_isGδ
---
## Statement

Suppose $X$ is a dense subspace of a compact Hausdorff space $K$.
Then $X$ is a $G_\delta$ in $K$ if and only if for every $x \in X$
one can choose neighbourhoods $U_n(x)$ in $X$, $n \in \mathbb N$,
so that every ultrafilter containing some $U_n(x_n)$ at each stage $n$
converges in $X$.

## Proof

Suppose $X = \bigcap_n V_n$ with each $V_n$ open in $K$. By regularity
choose closed neighbourhoods $F_n(x)$ of $x$ in $K$ contained in $V_n$.
Put $U_n(x)=X\cap F_n(x)$. An ultrafilter containing a chosen member at
each stage has a limit in $K$ by compactness. The limit belongs to all
the chosen closed neighbourhoods, hence to $X$.

Conversely, given the neighbourhoods, let $W_n$ be the union of all
open sets in $K$ whose trace on $X$ lies inside some $U_n(x)$. Each
$W_n$ contains $X$. At $y\in\bigcap_n W_n$, the traces of neighbourhoods
of $y$ generate a proper filter on $X$ by density. Extend it to an
ultrafilter. It contains some $U_n(x_n)$ for each $n$, so converges
to a point of $X$. Since it also converges to $y$ in $K$, the Hausdorff
axiom gives $y\in X$. $\blacksquare$
