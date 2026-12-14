---
name: Every regular space is coherent
kind: implication
hypotheses: [regular]
conclusion: coherent
status: lean
lean: TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular
---
## Statement

Every [regular](../properties/regular.md) space is [coherent](../properties/coherent.md).

## Proof

Let $K$ be a compact saturated subset of a regular space $X$ and let $x \notin K$. Because $K$ is saturated, there is an open set $U \supseteq K$ with $x \notin U$. By regularity, each $y \in K$ has an open neighbourhood disjoint from an open neighbourhood of $X \setminus U$; compactness of $K$ yields a finite intersection of those neighbourhoods of $X \setminus U$, giving an open neighbourhood of $x$ disjoint from $K$. Hence every compact saturated subset is closed, so the intersection of two compact saturated subsets is closed in a compact set and therefore compact. $\blacksquare$
