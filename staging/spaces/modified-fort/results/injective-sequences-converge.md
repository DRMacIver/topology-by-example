---
name: Injective sequences converge to both new points
status: lean
lean: TopologyByExample.ModifiedFort.tendsto_infty_of_injective
order: 1
---
## Statement

Let $N$ be a set. In the modified Fort space on $N \cup \{\infty_1, \infty_2\}$, every injective
sequence converges to $\infty_1$ and to $\infty_2$.

## Proof

Let $(z_n)$ be an injective sequence and let $W$ be a neighbourhood of $\infty_i$. Then $W$
contains an open set containing $\infty_i$, so $W$ contains all but finitely many points of $N$,
and its complement is finite: finitely many points of $N$ and perhaps the other new point. Since
the sequence is injective, only finitely many $n$ have $z_n$ in that complement, so $z_n \in W$
for all sufficiently large $n$. $\blacksquare$
