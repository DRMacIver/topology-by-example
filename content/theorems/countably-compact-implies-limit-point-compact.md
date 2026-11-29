---
name: Countably compact spaces are limit point compact
kind: implication
hypotheses: [countably-compact]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.limitPointCompact_of_countablyCompactSpace
cross_ids:
  pi-base: [T000002]
---
## Statement

Every [countably compact](../properties/countably-compact.md) space is
[limit point compact](../properties/limit-point-compact.md): every infinite
subset has an accumulation point.

## Proof

Let $A$ be an infinite subset of a countably compact space $X$, and choose
distinct points $a_0, a_1, \dots$ of $A$. By the characterisation of
[countable compactness](../properties/countably-compact.md) by cluster points of
sequences, the sequence $(a_n)$ has a cluster point $y$. Every neighbourhood of
$y$ contains $a_n$ for infinitely many $n$, hence contains a point of $A$ other
than $y$, since the $a_n$ are distinct. So $y$ is an accumulation point of $A$.
$\blacksquare$
