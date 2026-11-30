---
name: A sequence taking each value finitely often converges to every point
status: lean
lean: TopologyByExample.CofiniteTopology.tendsto_of_finite_preimage_singleton
order: 5
---
## Statement

Let $(u_n)$ be a sequence in $X$ such that for every $a \in X$ there are only
finitely many $n$ with $u_n = a$. Then $(u_n)$ converges to every point of $X$.

## Proof

Let $x \in X$, and let $W$ be an open set containing $x$; its complement $F$ is
finite. Each $a \in F$ equals $u_n$ for only finitely many $n$, so there are only
finitely many $n$ with $u_n \in F$. Hence $u_n \in W$ for all sufficiently large
$n$. $\blacksquare$
