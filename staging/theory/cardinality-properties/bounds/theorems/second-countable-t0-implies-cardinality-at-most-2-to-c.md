---
name: Every second countable T₀ space has cardinality at most $2^{\mathfrak{c}}$
kind: implication
hypotheses:
- second-countable
- t0
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0
---
## Statement

Every second countable T₀ space has cardinality at most $2^{\mathfrak{c}}$.

## Proof

Let $\mathcal B$ be a countable base. The map $x\mapsto\{B\in\mathcal B:x\in B\}$ is injective, since the T₀ condition separates distinct points by an open set, and hence by a basic open set. Thus $|X|\le 2^{\aleph_0}=\mathfrak{c}\le 2^{\mathfrak{c}}$. $\blacksquare$
