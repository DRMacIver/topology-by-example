---
name: Dense completely metrizable subspaces are G-delta
kind: general
status: lean
lean: TopologyByExample.isGδ_of_dense_of_completelyMetrizable
---
## Statement

A dense completely metrizable subspace $S$ of a Hausdorff space $X$ is a
countable intersection of open subsets of $X$.

## Proof

Fix a compatible complete metric $d$ on $S$. For each $n\in\mathbb N$ and
$y\in S$, choose an open set $U_{n,y}\subseteq X$ whose intersection with $S$
is the $d$-ball of radius $1/(n+1)$ centred at $y$. Put
$V_n=\bigcup_{y\in S}U_{n,y}$. Each $V_n$ is open and contains $S$.

Suppose $x\in\bigcap_n V_n$. The traces on $S$ of the neighbourhoods of $x$
form a proper filter, since $S$ is dense. Given $\varepsilon>0$, choose $n$
with $1/(n+1)<\varepsilon/2$, and choose $y$ with $x\in U_{n,y}$.
The trace $U_{n,y}\cap S$ belongs to this filter and any two of its points
have distance less than $\varepsilon$. The filter is therefore Cauchy.
Completeness gives a limit $z\in S$. Continuity of the inclusion makes its
image filter converge to $z$ in $X$, while its definition makes that filter
converge to $x$. The Hausdorff property gives $x=z\in S$.
Consequently $S=\bigcap_n V_n$. $\blacksquare$
