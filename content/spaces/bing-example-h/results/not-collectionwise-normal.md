---
name: Failure of collectionwise normality
status: lean
lean: TopologyByExample.BingExampleH.not_collectionwiseNormalSpace
references:
  - {source: bing-1951-metrization, locator: "Example H, pp. 185–186"}
---
## Statement

Bing's Example H is not collectionwise normal.

## Proof

The singletons $\{x_p\}$ ($p \in \mathbb{R}$) form a discrete family of closed sets: each $\{x_p\}$ is closed because every point of $X \setminus M$ is isolated and every $x_r$ with $r \ne p$ has the spike $N(r, \emptyset, 0)$ avoiding $x_p$, and the family is discrete because every isolated point has its own singleton avoiding $M$ while each $x_p$ has $N(p, \emptyset, 0)$ meeting only $\{x_p\}$.

Suppose there were pairwise disjoint open sets $U_p$ ($p \in \mathbb{R}$) with $x_p \in U_p$. Each $U_p$ contains a spike $N(p, F_p, n_p)$ at $x_p$. By the [common-point theorem for assigned spikes](infinite-spikes.md), some point of $X$ lies in infinitely many of these spikes and hence in infinitely many $U_p$, contradicting pairwise disjointness. $\blacksquare$
