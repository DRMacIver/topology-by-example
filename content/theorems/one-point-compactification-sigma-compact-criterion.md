---
name: A T₁ space is σ-compact if the new point of its one-point compactification has a countable neighbourhood base
kind: general
status: lean
lean: TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty
concerns:
  properties: [sigma-compact, first-countable, t1]
  operators: [one-point-compactification]
---
## Statement

Let $X$ be a [T₁](../properties/t1.md) space, and suppose that the new point
$\infty$ of its [one-point compactification](../operators/one-point-compactification.md)
$X^*$ has a countable neighbourhood base. Then $X$ is
[σ-compact](../properties/sigma-compact.md).

## Proof

Let $N_0, N_1, \dots$ be a countable neighbourhood base at $\infty$, and choose open
sets $O_n$ with $\infty \in O_n \subseteq N_n$; they form a neighbourhood base at
$\infty$ as well. By the definition of the topology of $X^*$, each
$K_n = X \setminus O_n$ is compact. Let $x \in X$. The set $\{x\}$ is closed in
$X$, since $X$ is T₁, and compact, so $X^* \setminus \{x\}$ is an open
neighbourhood of $\infty$. It contains some $O_n$, and then $x \in K_n$. So
$X = \bigcup_n K_n$ is a countable union of compact sets. $\blacksquare$
