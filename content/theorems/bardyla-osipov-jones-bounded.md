---
name: 'Jones chains preserve $\kappa$-boundedness'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.kappaBounded_space
references:
  - {source: bardyla-osipov-2020, locator: "Proof of Theorem 3", note: "The chain of deleted planks."}
---
## Statement

Let $\kappa$ be an infinite cardinal, $Y$ a [$\kappa$-bounded](bardyla-osipov-bounded.md) space, and $H,K$ disjoint closed subsets of $Y$. The [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ is $\kappa$-bounded.

## Proof

Let $A\subseteq J(Y,H,K)$ have cardinality at most $\kappa$. We construct a closed compact set containing $A$. For $n\in\mathbb Z$ put
$$
 A_n=\{y:[n,y]\in A\},\qquad C_n=\overline{A_n}\quad\text{in }Y.
$$
Each map $y\mapsto[n,y]$ is injective, so $|A_n|\le\kappa$ and $C_n$ is compact. Put
$$
 D=\{-\infty,+\infty\}\cup\bigcup_{n\in\mathbb Z}[n,C_n].
$$

*Closedness.* Let $G_n=H$ for even $n$ and $G_n=K$ for odd $n$. The only identifications at level $n$ are with the adjacent levels along $G_{n-1}$ and $G_n$. Thus
$$
 \{y:[n,y]\in D\}
 =C_n\cup(C_{n-1}\cap G_{n-1})\cup(C_{n+1}\cap G_n)
$$
is closed. The complement of $D$ is open since it misses both ends and has open preimage at every level.

*Compactness.* From an open cover of $D$ choose one member containing each end. These two members cover all levels outside a finite interval of integers. For each remaining $n$ the set $[n,C_n]$ is compact as a continuous image of $C_n$, so finitely many more members cover $D$.

Now $\overline A$ is a closed subset of $D$, hence compact. $\blacksquare$
