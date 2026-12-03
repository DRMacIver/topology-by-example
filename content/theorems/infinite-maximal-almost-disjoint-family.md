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

A family of infinite subsets of $\mathbb{N}$ is *almost disjoint* if any two
distinct members have finite intersection, and *maximal* if it is not properly
contained in any larger almost-disjoint family. There exists an infinite
maximal almost-disjoint family of infinite subsets of $\mathbb{N}$.

## Proof

Using a bijection between $\mathbb{N} \times \mathbb{N}$ and $\mathbb{N}$,
transfer the sets $\{n\} \times \mathbb{N}$ ($n \in \mathbb{N}$) to countably
many pairwise disjoint infinite subsets of $\mathbb{N}$. These form an infinite
almost-disjoint family. Applying the
[maximal-extension theorem](almost-disjoint-maximal-extension.md) yields a
maximal almost-disjoint family containing it, which is therefore infinite.
$\blacksquare$
