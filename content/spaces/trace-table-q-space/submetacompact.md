---
value: false
status: lean
lean: TopologyByExample.TraceQSpace.not_submetacompact
---
## Proof

Use the open cover $\{B_j:j\in X\}$. Suppose a sequence of open
refinements $\mathcal V_n$ witnesses submetacompactness. For each
$x$ choose $n(x)$ such that only finitely many members of
$\mathcal V_{n(x)}$ contain $x$ and choose one of these members $W_x$.
Assign to each chosen set $W$ a single label $j(W)$ with
$W\subseteq B_{j(W)}$.

Use the [neighbourhood argument](sigma-discrete.md) with indices
$(x,m)\in X\times\mathbb N$, point $x$, neighbourhood $W_x$,
colour $(n(x),m)$ and specified label $j(W_x)$. Fix $y$ in the
resulting set $S$. For every $m$ there is a representative of colour
$(n(y),m)$ whose neighbourhood contains $y$ and whose label occurs
at no other representative. These representatives are distinct for
different $m$, so their neighbourhoods are distinct members of
$\mathcal V_{n(y)}$ containing $y$, contrary to finiteness.
$\blacksquare$
