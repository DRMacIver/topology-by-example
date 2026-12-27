---
value: false
status: lean
lean: TopologyByExample.GroupableLuzinSpace.not_omegaMenger
lean_proof: TopologyByExample.GroupableLuzinSpace.not_omegaMenger required_pos_ch
---
For each $n$ take the family of open sets
$$
U_{n,k}=\{x\in Y:x(n)<k\},\qquad k\in\mathbb Z.
$$
Every finite subset of $Y$ has its $n$th coordinates bounded above.
Each $U_{n,k}$ is proper, since writing the constant sequence $2k$ as
a [sum of two points of $Y$](results/full-sumset.md) gives at least
one point with $n$th coordinate at least $k$.
Thus each family is an $\omega$-cover.

For any finite choices from these covers take $b(n)\in\mathbb Z$
bounding the indices chosen in round $n$. Write $2b=x+y$ with $x,y\in Y$.
At each $n$, one of $x(n),y(n)$ is at least $b(n)$.
No selected member contains $\{x,y\}$. $\blacksquare$
