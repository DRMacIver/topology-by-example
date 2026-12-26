---
name: The Hausdorff subspaces
order: 5
status: lean
lean: TopologyByExample.VanDouwen.t2Space_iff_not_dense
---
## Statement

The subspace $S$ is Hausdorff if and only if $S$ is not dense in $X$.

## Proof

*Non-dense subspaces are Hausdorff.* Take a [finite cover](finite-cover.md)
by sets $P_A$. The union of their [closed diagonals](branch-diagonal.md)
meets $S\times S$ exactly in the diagonal of $S$. This diagonal is
therefore closed.

*Dense subspaces are not Hausdorff.* A dense subspace is
[hyperconnected](../values/hyperconnected.md) and
[has distinct points](../values/nontrivial.md). Their open
neighbourhoods must meet. $\blacksquare$
