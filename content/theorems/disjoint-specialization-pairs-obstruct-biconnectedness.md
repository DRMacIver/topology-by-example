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

Because $b \in \overline{\{a\}}$, every relatively open neighbourhood of $b$ in
$\{a, b\}$ contains $a$, so $\{a, b\}$ cannot be split into two disjoint
nonempty relatively open sets and is therefore connected. Similarly,
$\{c, d\}$ is connected. Since $a, b, c, d$ are distinct, $\{a, b\}$ and
$\{c, d\}$ are disjoint two-point connected subsets of $X$, which
[rules out biconnectedness](disjoint-connected-subsets-of-biconnected.md).
$\blacksquare$
