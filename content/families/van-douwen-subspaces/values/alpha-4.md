---
property: alpha-4
value: true
status: lean
lean: TopologyByExample.VanDouwen.alpha_four_subspace
---
Fix $x\in S$ and countably infinite $T_i\subseteq S$ converging to $x$.
Put $T=\bigcup_i T_i$. By the [convergence criterion](../results/convergence.md)
each $T_i$ meets every branch labelled differently from $x$ in a finite set.

*Finitely many such branches meet $T$ infinitely.* Remove those branches
from $T$. The remainder still meets each $T_i$ infinitely and converges
to $x$.

*Infinitely many such branches meet $T$ infinitely.* Choose distinct
ones $A_0,A_1,\ldots$ and put
$$
W=\bigcup_n\left((A_n\cap T)\setminus\bigcup_{i\le n}T_i\right).
$$
Each term is infinite since each $A_n\cap T_i$ is finite. Thus $W$ is
positive. For fixed $i$, only the first $i$ terms can meet $T_i$, so
$W\cap T_i$ is finite.

Take a branch $B$ labelled $x$ with $B\cap W$ infinite. Almost
disjointness gives convergence of $B\cap W$ to $x$. Since it lies
in $T$ and meets each $T_i$ in a finite set, it meets infinitely
many $T_i$. $\blacksquare$
