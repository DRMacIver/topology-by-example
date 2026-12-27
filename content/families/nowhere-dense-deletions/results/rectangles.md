---
name: 'Deleting small sets from connected rectangles'
order: 37
status: lean
lean: TopologyByExample.ThinDeletion.punctured_patch
---
## Statement

Let $Y$ be a crowded Polish space. For nonempty connected
open subsets $U,V$ of $Y$ and $E\subseteq Y^2$ of size
less than $\mathfrak c$, the set $(U\times V)\setminus E$
is connected in $(Y^2)_\kappa$.

## Proof

Each nonempty open subset of $Y$ is uncountable by the
Baire property and is itself Polish, so has cardinality
$\mathfrak c$. The sets $A=U\setminus\pi_1(E)$ and
$B=V\setminus\pi_2(E)$ are therefore dense in $U$ and $V$,
respectively. The [connected grid](../../../theorems/connected-grid-of-fibres.md)
$$
  (A\times V)\cup(U\times B)
$$
misses $E$ and is dense in $U\times V$. In the original
topology the remaining set is
[between this grid and its closure](../../../theorems/preconnected-between-closure.md),
so it is connected. It has the same closure as the open
rectangle, so [remains connected](connected-over.md). $\blacksquare$
