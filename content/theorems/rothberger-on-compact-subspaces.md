---
name: '$k$-Rothberger spaces with Rothberger compact subspaces are Rothberger'
kind: general
concerns:
  properties: [k-rothberger, rothberger]
status: lean
lean: TopologyByExample.CoverGames.rothberger_of_compact_subspaces
---
## Statement

Suppose $X$ is [$k$-Rothberger](../properties/k-rothberger.md) and every
compact subspace of $X$ is [Rothberger](../properties/rothberger.md).
Then $X$ is Rothberger.

## Proof

Let $(\mathcal U_j)_{j\in\mathbb N}$ be a sequence of nonempty open
covers of $X$. Partition $\mathbb N$ into infinitely many infinite
sets $B_n$. For each $n$ put
$$
\mathcal V_n=
\left\{\bigcup_{j\in B_n}U_j:
    U_j\in\mathcal U_j\text{ for each }j\in B_n\right\}.
$$

Each compact set $K$ lies in a member of $\mathcal V_n$. Indeed,
restrict the covers indexed by $B_n$ to $K$ and use the Rothberger
property of $K$. For each selected set choose an original member whose
intersection with $K$ is that set. Their union contains $K$.

If $X\in\mathcal V_n$ for some $n$, the corresponding choices on $B_n$
cover $X$, so make arbitrary choices elsewhere. Otherwise the families
$\mathcal V_n$ are $k$-covers. Select one union from each to form a
$k$-cover, and use the choices giving these unions. They cover $X$
since each singleton lies in one of the selected unions. $\blacksquare$
