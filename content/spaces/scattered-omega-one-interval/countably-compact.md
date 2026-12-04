---
value: true
status: lean
lean: TopologyByExample.ScatteredOmegaOneInterval.countablyCompactSpace
---
We show that every sequence $(t_n, \alpha_n)_{n \in \mathbb{N}}$ in $X$ has a cluster point, which is equivalent to [countable compactness](../../properties/countably-compact.md).

Because $I$ is compact, the sequence $(t_n)_{n \in \mathbb{N}}$ has a cluster point $t_0 \in I$ in the Euclidean topology. Because $\{\alpha_n : n \in \mathbb{N}\}$ is a countable subset of $\omega_1$, it is bounded above by some $\alpha_0 \in \omega_1$. Let $\alpha = \alpha_0 + 1 \in \omega_1$.

We show that $(t_0, \alpha)$ is a cluster point of $(t_n, \alpha_n)$. Let $U \subseteq X$ be an open neighbourhood of $(t_0, \alpha)$. Since $0 < \alpha$, openness of $U$ gives a Euclidean open neighbourhood $V \subseteq I$ of $t_0$ such that $V \times \{\beta \in \omega_1 : \beta < \alpha\} \subseteq U$. Because $t_0$ is a cluster point of $(t_n)$, there are infinitely many $n \in \mathbb{N}$ with $t_n \in V$. For every such $n$, we have $\alpha_n \le \alpha_0 < \alpha$, so $(t_n, \alpha_n) \in U$. Thus $(t_0, \alpha)$ is a cluster point of the sequence, and $X$ is countably compact. $\blacksquare$

Since [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md) and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md), it follows that $X$ is countably paracompact and countably metacompact.
