---
name: Dense completely metrizable subspaces are G-delta
kind: general
status: lean
lean: TopologyByExample.isGδ_of_dense_of_completelyMetrizable
---
## Statement

A dense [completely metrizable](../properties/completely-metrizable.md) subspace $S$ of a Hausdorff space $X$ is a countable intersection of open subsets of $X$.

## Proof

Fix a compatible complete metric $d$ on $S$. For each $n \in \mathbb{N}$ and each $y \in S$, choose an open set $U_{n, y} \subseteq X$ whose intersection with $S$ is the open $d$-ball $B_d(y, 1/(n + 1))$, and put $V_n = \bigcup_{y \in S} U_{n, y}$. Each $V_n$ is open in $X$ and contains $S$, so $S \subseteq \bigcap_{n \in \mathbb{N}} V_n$.

Conversely, suppose $x \in \bigcap_{n \in \mathbb{N}} V_n$. Because $S$ is dense in $X$, every neighbourhood of $x$ meets $S$, so the traces $\{N \cap S : N \text{ a neighbourhood of } x \text{ in } X\}$ form a proper filter $\mathcal{F}$ on $S$. Given $\varepsilon > 0$, choose $n \in \mathbb{N}$ with $1/(n + 1) < \varepsilon / 2$, and choose $y \in S$ with $x \in U_{n, y}$. Then $U_{n, y}$ is an open neighbourhood of $x$ in $X$, so $U_{n, y} \cap S = B_d(y, 1/(n + 1))$ belongs to $\mathcal{F}$, and by the triangle inequality any two points of $B_d(y, 1/(n + 1))$ have $d$-distance less than $2/(n + 1) < \varepsilon$. Thus $\mathcal{F}$ is a Cauchy filter in the complete metric space $(S, d)$, so it converges to some point $z \in S$.

If $z \ne x$, Hausdorffness of $X$ gives disjoint open neighbourhoods $W_x$ of $x$ and $W_z$ of $z$ in $X$. Because $\mathcal{F}$ converges to $z$ in $S$, we have $W_z \cap S \in \mathcal{F}$, so there is a neighbourhood $N_x$ of $x$ in $X$ with $N_x \cap S \subseteq W_z \cap S$. Then $(N_x \cap W_x) \cap S \subseteq W_x \cap W_z = \emptyset$, contradicting density of $S$ in $X$. Hence $x = z \in S$, proving $S = \bigcap_{n \in \mathbb{N}} V_n$. $\blacksquare$
