---
name: A cylinder basis for sequential inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.isTopologicalBasis_cylinders
concerns:
  properties: []
---
## Statement

Let $(X_n)_{n \ge 0}$ be a sequence of topological spaces with continuous bonding maps $f_n : X_{n+1} \to X_n$, and let
$$L = \left\{x \in \prod_{n \ge 0} X_n : f_n(x_{n+1}) = x_n \text{ for every } n \in \mathbb{N}\right\}$$
be their *inverse limit* with the subspace topology from $\prod_{n \ge 0} X_n$ and coordinate projections $\pi_n(x) = x_n$. Then the finite open coordinate cylinders
$$\bigcap_{n \in F} \pi_n^{-1}(U_n),$$
where $F \subseteq \mathbb{N}$ is finite and each $U_n \subseteq X_n$ is open, form a base for the topology of $L$.

## Proof

The sets $\prod_{n \ge 0} V_n$, where $V_n = U_n$ is open in $X_n$ for $n$ in a finite set $F \subseteq \mathbb{N}$ and $V_n = X_n$ for $n \notin F$, form a base for the product topology on $\prod_{n \ge 0} X_n$. Because $L$ carries the subspace topology, intersecting this base with $L$ gives a base for $L$, and the intersection of $\prod_{n \ge 0} V_n$ with $L$ is precisely $\bigcap_{n \in F} \pi_n^{-1}(U_n)$. $\blacksquare$
