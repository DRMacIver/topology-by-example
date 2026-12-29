---
value: true
status: lean
lean: TopologyByExample.ColumnBranches.sigmaLocallyFiniteKNetwork
---
In $X$ the singletons form a $k$-network since
[compact sets are finite](../luzin-columns/anticompact.md).
Group them by the [closed discrete pieces](../luzin-columns/sigma-closed-discrete.md).
Each family is locally finite, since a point outside its piece can
avoid it and a point in it can avoid every other point of the piece.

In $V$ use all singletons and all tails $T_m$. For each $m$ group
$T_m$ with $\{t\}$ and the singletons outside $T_m$. This family
is locally finite. At $t$ use $T_m$ itself, and elsewhere there is a
finite open neighbourhood.

For a compact set $K$ in an open set $U$ of $V$, if $t\notin K$
then $K$ is finite since its points have finite open neighbourhoods.
If $t\in K$, choose $T_m\subseteq U$. The compact set
$K\setminus T_m$ is finite by the same argument. Thus finitely
many members suffice to cover $K$ inside $U$ in either case.

The [product theorem](../../theorems/products-preserve-sigma-locally-finite-k-networks.md)
gives a σ-locally finite $k$-network on $X\times V$. Retain it and
add the singleton $\{a\}$. The trace of each compact set on the
product is compact since the product is closed. Local finiteness
of each family on the product persists, since $a$ is isolated and
adjoining $a$ to an open subset of the product gives an open set.
$\blacksquare$
