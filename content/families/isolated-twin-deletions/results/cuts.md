---
name: 'Clopen cuts on the retained set'
order: 1
status: lean
lean: TopologyByExample.IsolatedTwins.Data.cuts
---
## Statement

The space $K$ is Hausdorff, the code projection $p:K\to C$ is
continuous and at $x\in K$ the sets
$$
U_m(x)=K\cap P_x\cap p^{-1}([p(x)|m])
$$
form a clopen neighbourhood base. Here $[a|m]$ denotes the
cylinder determined by the first $m$ digits of $a$. The map $p$
is injective on $U_0(x)$.

## Proof

Restrict the [ambient cuts](../../paired-cantor-patches/results/sheets.md)
to the subspace. The whole patch at $x$ projects injectively,
and $U_0(x)$ is its trace on $K$. $\blacksquare$
