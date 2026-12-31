---
value: false
status: lean
lean: TopologyByExample.Alpha.NoethLabels.not_four_square
---
For each $n$ choose an injective sequence $(b_{nk})_k$ in
$B_n\setminus\bigcup_{j<n}B_j$, which is infinite by almost
disjointness. The sequences
$$
k\longmapsto \big((0,b_{nk}),(1,b_{nk})\big)
$$
converge to $(\infty,\infty)$ since $B_n$ is reserved and hence
meets every member of $\mathcal A_0\cup\mathcal A_1$ in a finite set.

If the square had $\alpha_4$, the
[diagonal subsequence theorem](../../theorems/alpha-4-subsequence-diagonal.md)
would give a convergent selection with the same limit from strictly
increasing row indices. Its set of integers is infinite, since the
rows are disjoint. This set meets each $B_j$ in a finite set because
only rows with $n\le j$ can contribute. Convergence in coordinate $i$
also forces finite intersection with each member of $\mathcal A_i$.
This contradicts maximality of $\mathcal M$.
$\blacksquare$
