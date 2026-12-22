---
name: Artinian spaces and well-quasi-orders
kind: general
concerns: {properties: [artinian]}
status: lean
lean: TopologyByExample.ArtinianSpace.iff_wellQuasiOrdered
---
## Statement

Write $x\preceq y$ when $y\in\overline{\{x\}}$, so that open sets are
lower sets. A space $X$ is [Artinian](../properties/artinian.md) if and only
if $\preceq$ is a **well-quasi-order**. This means that every sequence
$(x_n)$ in $X$ contains a pair $x_i\preceq x_j$ with $i<j$.

## Proof

Suppose $X$ is Artinian. In the range of the sequence choose a
[finite dense subset](artinian-subsets-have-finite-cofinal-sets.md) $F$.
Take $j$ large enough that every member of $F$ has already appeared.
Some member of $F$ specialises to $x_j$, giving the required pair.

Conversely, suppose some nonempty collection of opens has no minimal
member. Choose a strictly decreasing sequence $U_0,U_1,\ldots$ from it
and points $x_i\in U_i\setminus U_{i+1}$. For $i<j$, the open set
$U_{i+1}$ contains $x_j$ and misses $x_i$. Thus $x_i\npreceq x_j$,
contradicting the well-quasi-order condition. $\blacksquare$
