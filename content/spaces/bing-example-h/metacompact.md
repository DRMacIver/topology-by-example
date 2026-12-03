---
value: false
status: lean
lean: TopologyByExample.BingExampleH.not_metacompactSpace
---
## Proof

Consider the open cover $\mathcal{U}$ consisting of all open subsets of $X$ that meet $M$ in at most one point; this covers $X$ because every spike $N(p, F, n)$ meets $M$ only at $x_p$ and every point of $X \setminus M$ is isolated. Suppose $\mathcal{V}$ were a point-finite open refinement of $\mathcal{U}$.

For each $p \in \mathbb{R}$, choose $V_p \in \mathcal{V}$ containing $x_p$. Since each set in $\mathcal{V}$ is contained in some member of $\mathcal{U}$ and thus meets $M$ in at most one point, the sets $V_p$ are pairwise distinct. Each $V_p$ contains a spike $N(p, F_p, n_p)$ at $x_p$, and [infinitely many assigned spikes have a common point](results/infinite-spikes.md). That point lies in infinitely many distinct sets $V_p \in \mathcal{V}$, contradicting point-finiteness. $\blacksquare$
