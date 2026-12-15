---
value: true
status: lean
lean: instance
---
## Proof

Let $(x_n)_{n \in \mathbb{N}}$ be a sequence in $G$. The union of the finite supports of the $x_n$ is a countable subset of $\omega_1$, so it has a strict upper bound $\beta < \omega_1$. Put $m = -e_\beta$. For every $n$, the largest ordinal where $m$ and $x_n$ differ is $\beta$, where $m(\beta) = -1 < 0 = x_n(\beta)$, so $m < x_n$. Every open neighbourhood $U$ of $m$ is an up-set and therefore contains $x_n$ for all $n$. Hence $(x_n)$ itself converges to $m$, so the space is sequentially compact. $\blacksquare$
