---
name: '$T_1$ $k_{\omega,1}$-spaces are hemicompact'
kind: implication
hypotheses: [k-omega-1-space, t1]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CompactTests.omega_hemi
---
## Statement

$T_1$ $k_{\omega,1}$-spaces are hemicompact.

## Proof

Let $K_n$ be an increasing compact cover testing closedness. Suppose
a compact set $C$ is contained in no $K_n$. Pick $x_n\in C\setminus K_n$.
Every tail $D_m=\{x_n:n\ge m\}$ meets each $K_j$ in only finitely many
points, since $x_n\notin K_j$ for $n\ge j$. Thus $D_m$ has closed trace
on each stage and is closed. The complements of the tails form an
increasing open cover, since each point belongs to some stage.
No such complement contains $C$, contrary to compactness. $\blacksquare$
