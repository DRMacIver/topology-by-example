---
name: Hyperconnected semiregular spaces are indiscrete
kind: implication
hypotheses: [hyperconnected, semiregular]
conclusion: indiscrete
status: lean
lean: TopologyByExample.indiscreteTopology_of_preirreducibleSpace_of_semiregularSpace
cross_ids:
  pi-base: [T000035, T000054, T000096, T000262, T000282, T000393]
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md)
[semiregular](../properties/semiregular.md) space is
[indiscrete](../properties/indiscrete.md).

## Proof

Let $X$ be hyperconnected and semiregular, and let $U$ be a nonempty open set,
with $x \in U$. Since $X$ is semiregular, there is a regular open set $V$ with
$x \in V \subseteq U$. Every nonempty open set meets $V$, since $X$ is
hyperconnected and $V$ is nonempty, so $V$ is dense: $\overline{V} = X$. Then
$V = \operatorname{int} \overline{V} = \operatorname{int} X = X$, so $U = X$. So the
only open sets are $\emptyset$ and $X$. $\blacksquare$
