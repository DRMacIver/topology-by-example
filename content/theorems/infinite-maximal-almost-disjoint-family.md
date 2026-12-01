---
name: There exists an infinite maximal almost-disjoint family
kind: general
status: lean
lean: TopologyByExample.exists_infinite_maximalAlmostDisjointFamily
references:
- source: gillman-jerison
  locator: Problem 5I.1, p. 79
concerns:
  spaces:
  - mad-psi-space
---
## Statement

There is an infinite maximal almost-disjoint family of infinite subsets of $\mathbb N$.

## Proof

Use a bijection between $\mathbb N\times\mathbb N$ and $\mathbb N$ to obtain countably many pairwise disjoint infinite subsets of $\mathbb N$, one for each set $\{n\}\times\mathbb N$. Apply the [maximal-extension theorem](almost-disjoint-maximal-extension.md). The resulting family contains the original infinite family. $\blacksquare$
