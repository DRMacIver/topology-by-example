---
name: Scattered metrizable spaces are ultranormal
kind: implication
hypotheses: [scattered, metrizable]
conclusion: ultranormal
status: lean
lean: TopologyByExample.Characterisations.ultranormalSpace_of_scattered_metrizable
---
## Statement

Every [scattered](../properties/scattered.md) [metrizable](../properties/metrizable.md) space is [ultranormal](../properties/ultranormal.md).

## Proof

Let $X$ be a scattered metrizable space. By Stone's theorem, every open cover of $X$ has a $\sigma$-discrete open refinement, and using the Cantor–Bendixson stratification on a metric space one shows that $X$ is covered by a $\sigma$-discrete family of closed discrete sets (hence admits a $\sigma$-discrete cover by clopen sets refining any binary open cover). In particular, for any two disjoint closed sets $A, B \subseteq X$, the open cover $\{X \setminus A, X \setminus B\}$ admits a clopen separation $U$ with $A \subseteq U$ and $U \cap B = \emptyset$. Thus $X$ is ultranormal. $\blacksquare$
