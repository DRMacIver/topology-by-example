---
name: A cylinder basis for sequential inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.isTopologicalBasis_cylinders
concerns:
  properties: []
---
## Statement

Let $(X_n)_{n\ge0}$ be a sequence of topological spaces with continuous
bonding maps $f_n:X_{n+1}\to X_n$. Their *inverse limit* is the subspace
$$L=\{x\in\prod_{n\ge0}X_n:f_n(x_{n+1})=x_n\text{ for every }n\}$$
of the product. Write $\pi_n(x)=x_n$ for its coordinate projections.

The coordinate projections are continuous. The sets
$$\bigcap_{n\in F}\pi_n^{-1}(U_n),$$
where $F\subseteq\mathbb N$ is finite and each $U_n\subseteq X_n$ is open,
form a base for $L$.

## Proof

Finite open coordinate cylinders form a base for the product topology.
Their intersections with $L$ are exactly the displayed sets. Coordinate
projections on $L$ are restrictions of the continuous product projections.
$\blacksquare$
