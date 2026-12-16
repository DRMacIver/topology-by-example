---
name: Open branches
order: 1
status: lean
lean: TopologyByExample.BranchingLine.embedding
---
## Statement

Each branch $b_F$ of the [branching line](../index.md) is an open
embedding of $\mathbb R$.

## Proof

The map is continuous by definition and injective by its first
coordinate. For every open $U\subseteq\mathbb R$ and finite $G$,
$$
 b_G^{-1}(b_F(U))=U\cap\bigcap_{s\in F\mathbin{\triangle}G}(-\infty,s).
$$
Indeed, the two branches agree at $t$ precisely when no switch time
in their symmetric difference has been reached. The intersection is
finite, so the right hand side is open. Thus $b_F$ is open. $\blacksquare$
