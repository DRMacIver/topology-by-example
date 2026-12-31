---
name: 'A countable weak base from compact sets absorbing convergence'
kind: general
concerns:
  properties: [sequential, compact, first-countable, weakly-first-countable]
status: lean
lean: TopologyByExample.AlphaNetwork.weak_ambient
---
## Statement

Suppose $X$ is [sequential](../properties/sequential.md) and every
[compact](../properties/compact.md) subspace is
[first countable](../properties/first-countable.md).
Suppose each $x\in X$ admits a compact set $K_x$ containing the
intersection of all neighbourhoods of $x$ and containing all but
finitely many points of each set converging cofinitely to $x$.
Then $X$ is [weakly first countable](../properties/weakly-first-countable.md).

## Proof

Choose a decreasing countable open neighbourhood base $B_n(x)$ at $x$
in $K_x$. Every ambient neighbourhood of $x$ contains some $B_n(x)$.

Every sequence converging to $x$ is eventually in $K_x$. Indeed,
its range converges cofinitely to $x$, so it has only finitely many
distinct values outside $K_x$. Each such value is missed by some
neighbourhood of $x$ and therefore occurs only finitely often.
Consequently the sequence is eventually in each $B_n(x)$ too.

Suppose $U$ contains some $B_n(x)$ for each $x\in U$. No sequence
in the complement of $U$ can converge to a point of $U$. Sequentiality
makes $U$ open, giving the weak base criterion. $\blacksquare$
