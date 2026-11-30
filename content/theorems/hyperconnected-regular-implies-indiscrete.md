---
name: Hyperconnected regular spaces are indiscrete
kind: implication
hypotheses: [hyperconnected, regular]
conclusion: indiscrete
status: lean
lean: TopologyByExample.indiscreteTopology_of_preirreducibleSpace_of_regularSpace
cross_ids:
  pi-base: [T000262, T000282]
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space that is
[regular](../properties/regular.md) is [indiscrete](../properties/indiscrete.md).

## Proof

Let $X$ be hyperconnected and regular. We show that every nonempty open set
$U \subseteq X$ is $X$. Choose $y \in U$. By the equivalent form of
[regularity](../properties/regular.md), the neighbourhood $U$ of $y$ contains a closed
neighbourhood $C$ of $y$. The interior of $C$ contains $y$, so it is a nonempty open
set; it meets every nonempty open set, so every point of $X$ lies in its closure.
Since $C$ is closed and contains its interior, $C$ contains that closure, so
$C = X$ and $U = X$. Hence the only open sets of $X$ are $\emptyset$ and $X$.
$\blacksquare$
