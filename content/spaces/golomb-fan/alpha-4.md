---
value: false
status: lean
lean: TopologyByExample.GolombFan.not_alphaFour
---
Choose one point $p_{i,j}$ from each diagonal square $C_{ij}$ and set $S_i = \{p_{i,j} : j \in \mathbb{N}\}$. Each $S_i$ is countably infinite (the squares are pairwise disjoint), and every basic open neighbourhood of $p$ contains all but finitely many points of $S_i$, so $S_i$ converges to $p$.

Suppose a countably infinite set $A \subseteq \bigcup_i S_i$ converges to $p$ and meets infinitely many $S_i$. For each $i$ such that $S_i \cap A \neq \emptyset$, pick $f(i) \in \mathbb{N}$ with $p_{i, f(i)} \in A$. On the remaining indices set $f(i)=0$. The [basic neighbourhood](index.md) $U=B_{f+1}$ of $p$ starts row $i$ at $j=f(i)+1$, so it misses every chosen point. Hence $A \setminus U$ contains the infinitely many distinct points $p_{i, f(i)}$, contradicting convergence of $A$ to $p$. $\blacksquare$
