---
name: Network intersections along a net of uncountable cofinality
kind: general
concerns:
  properties: [sigma-locally-finite-network, pseudoradial, countable-fan-tightness]
status: lean
lean: TopologyByExample.NetworkRadial.to_layers_eventually
---
## Statement

Let $X$ have a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Suppose $(s_i)$ is a net converging to $x$, indexed by a nonempty
linearly ordered set with no countable cofinal subset. Write $R$
for its range. For every sufficiently late $i$ there is a sequence
$(A_n)$ of subsets of $R$ such that $x\in\overline{A_n}$ for all $n$
and every neighbourhood of $s_i$ contains all but finitely many $A_n$.

## Proof

Write the network as a union of locally finite families $\mathcal N_n$.
Choose a neighbourhood $U_n$ of $x$ meeting only finitely many
members of $\mathcal N_n$. Since every countable set of indices
has an upper bound, some tail lies in every $U_n$. Thus only
countably many network members meet that tail.

Consider all finite intersections $W$ of those members. If
$x\notin\overline{W\cap R}$ then the net eventually misses $W$.
There are only countably many intersections, so some further tail
misses all such $W$ simultaneously.

Fix a term $s_i$ on this further tail. Enumerate the network members
containing it, with repetitions if necessary. Let $A_n$ be the
intersection of $R$ with the first $n$ members. The choice of the
tail gives $x\in\overline{A_n}$. Each neighbourhood of $s_i$ contains
one of the enumerated members and hence all subsequent $A_n$.
$\blacksquare$
