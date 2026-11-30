---
name: Scattered if and only if conversely well-ordered
status: lean
lean: Topology.IsUpperSet.scatteredSpace_iff
order: 5
---
## Statement

Let $X$ be a linearly ordered set with its closed-ray topology. Then $X$ is scattered if and only
if every nonempty subset of $X$ has a greatest element.

## Proof

Let $S \subseteq X$ and $x \in S$. The smallest neighbourhood of $x$ is $[x, \to)$, so $x$ is
isolated in $S$ exactly when $[x, \to) \cap S = \{x\}$, that is, when $x$ is the greatest element
of $S$. So every nonempty subset of $X$ has an isolated point if and only if every nonempty subset
has a greatest element. $\blacksquare$
