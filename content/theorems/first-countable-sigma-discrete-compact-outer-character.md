---
name: Countable character of compact subsets in first countable σ-discrete spaces
kind: general
concerns:
  properties: [first-countable, sigma-discrete, compact, countable-type]
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.countable_character
---
## Statement

Each [compact](../properties/compact.md) subset $K$ of a
[first countable](../properties/first-countable.md),
[σ-discrete](../properties/sigma-discrete.md) space has a countable
outer base. That is, there are countably many open supersets of
$K$ such that every open superset of $K$ contains one of them.

## Proof

Choose a [countable subset](compact-sets-in-first-countable-sigma-discrete-spaces.md)
$A\subseteq K$ such that every open set containing $A$ contains $K$.
At each point of $A$ choose a countable base of open neighbourhoods.
Form all finite unions of these basic neighbourhoods, including the
empty union, and retain those unions that contain $K$.

If $U$ is open and contains $K$, the chosen neighbourhoods inside
$U$ cover $A$. Their union therefore contains $K$. A finite subcover
of $K$ gives one of the required unions inside $U$. $\blacksquare$
