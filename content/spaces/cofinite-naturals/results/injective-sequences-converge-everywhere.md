---
name: An injective sequence converges to every point
status: lean
lean: TopologyByExample.CofiniteNat.tendsto_of_injective
order: 4
---
## Statement

Let $(u_k)$ be a sequence in $\mathbb{N}$ with $u_j \ne u_k$ for $j \ne k$. Then
$u_k \to x$ for every $x \in \mathbb{N}$.

## Proof

Let $U$ be an open set containing $x$. Its complement $F$ is finite, and since
the terms are distinct, only finitely many $k$ have $u_k \in F$. So $u_k \in U$
for all large $k$. $\blacksquare$
