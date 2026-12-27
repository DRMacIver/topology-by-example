---
name: "Finite point closures in a Noetherian Alexandrov chain with the Scott topology"
kind: general
concerns: {properties: [t0, hereditarily-connected, alexandrov, noetherian, scott]}
status: lean
lean: TopologyByExample.ChainSpace.finite_closure_of_noetherian_scott
---
## Statement

Let $X$ be a [$T_0$](../properties/t0.md),
[hereditarily connected](../properties/hereditarily-connected.md),
[Alexandrov](../properties/alexandrov.md) space. If $X$ is
[Noetherian](../properties/noetherian.md) and has the
[Scott topology](../properties/scott.md),
then every singleton in $X$ has finite closure.

## Proof

In the [linear specialization order](alexandrov-chain-linear-order.md)
the open sets are precisely the upper sets. Each nonempty
$A\subseteq X$ is compact. Its cover by the open rays
$[a,\infty)$ for $a\in A$ therefore has a finite subcover.
The least of the finitely many chosen endpoints is the least
element of $A$. Thus the order is well-founded.

Proceed by induction in this order. If $x$ is least, then
$\overline{\{x\}}=\{x\}$. Otherwise $x$ has an
[immediate predecessor](alexandrov-chain-scott-iff-predecessors.md)
$p$. The initial segment $\overline{\{p\}}$ is finite by induction
and $\overline{\{x\}}=\overline{\{p\}}\cup\{x\}$. $\blacksquare$
