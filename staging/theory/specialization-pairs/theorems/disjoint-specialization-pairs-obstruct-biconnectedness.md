---
name: Disjoint pairs of comparable points obstruct biconnectedness
kind: general
concerns: {properties: [biconnected, connected]}
status: lean
lean: TopologyByExample.not_biconnected_of_specialization_pairs
---
## Statement

Suppose $a,b,c,d$ are four distinct points of a space $X$, with
$b\in\overline{\{a\}}$ and $d\in\overline{\{c\}}$. Then $X$ is not
[biconnected](../properties/biconnected.md).

## Proof

Every relatively open neighbourhood of $b$ in $\{a,b\}$ contains $a$, so
this pair is connected. Similarly $\{c,d\}$ is connected. The two pairs
are disjoint, which [rules out biconnectedness](disjoint-connected-subsets-of-biconnected.md).
$\blacksquare$
