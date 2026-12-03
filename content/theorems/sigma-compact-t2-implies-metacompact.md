---
name: Hausdorff sigma-compact spaces are metacompact
kind: implication
hypotheses: [sigma-compact, t2]
conclusion: metacompact
status: lean
lean: TopologyByExample.metacompactSpace_of_sigmaCompactSpace_of_t2Space
---
## Statement

Every Hausdorff [$\sigma$-compact](../properties/sigma-compact.md) space is [metacompact](../properties/metacompact.md).

## Proof

Let $X$ be a Hausdorff $\sigma$-compact space, and write $X = \bigcup_{n \in \mathbb{N}} K_n$ with each $K_n$ compact. Since $X$ is Hausdorff, each $K_n$ is closed, and therefore every finite union $C_n = \bigcup_{j < n} K_j$ is closed (with $C_0 = \emptyset$).

Given an open cover $\mathcal{U}$ of $X$, choose for each $n \in \mathbb{N}$ a finite subfamily $\mathcal{F}_n \subseteq \mathcal{U}$ covering $K_n$, and set
$$\mathcal{V} = \{U \setminus C_n : n \in \mathbb{N},\; U \in \mathcal{F}_n\}.$$
Each set $U \setminus C_n$ is open and contained in $U \in \mathcal{U}$, so $\mathcal{V}$ is an open refinement of $\mathcal{U}$. To see that $\mathcal{V}$ covers $X$, let $x \in X$ and let $n$ be the least index with $x \in K_n$; then $x \notin C_n$ and $x \in U$ for some $U \in \mathcal{F}_n$, so $x \in U \setminus C_n$. Finally, to check point-finiteness, fix $x \in X$ and choose $N$ with $x \in K_N$. For every $n > N$ we have $x \in C_n$, so $x$ belongs to no set $U \setminus C_n$ with $n > N$. Since each $\mathcal{F}_n$ is finite, $x$ belongs to only finitely many members of $\mathcal{V}$. $\blacksquare$
