---
name: 'Every subspace is Rothberger when open sets fill their projected closures up to countable sets'
kind: general
concerns:
  properties: [rothberger, hereditarily-lindelof, second-countable]
status: lean
lean: TopologyByExample.SplitLuzin.hereditary_of_gap
---
## Statement

Let $p:X\to Y$ be any map to a
[second-countable space](../properties/second-countable.md) such that
$p^{-1}(\overline{p(U)})\setminus U$ is countable for every open
$U\subseteq X$. Then every subspace of $X$ is
[Rothberger](../properties/rothberger.md).

## Proof

The empty subspace is Rothberger. Let $T\subseteq X$ be
nonempty. Given a sequence of open covers of
$T$, write their members as traces of open sets in $X$. Choose
$t_n\in T$ such that $\{p(t_n):n\in\mathbb N\}$ is dense in $p(T)$.
From cover $2n$ choose a member containing $t_n$. If $U$ is the
union of the corresponding open sets in $X$, then
$T\subseteq p^{-1}(\overline{p(U)})$. The remaining set $T\setminus U$
is countable. Use the odd covers to cover its points one at a time. $\blacksquare$
