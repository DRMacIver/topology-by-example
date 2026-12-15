---
name: 'Subparacompact spaces with the cofinite topology are countable'
kind: implication
hypotheses: [has-cofinite-topology, subparacompact]
conclusion: countable
status: lean
lean: TopologyByExample.NetworkPairs.countable_cofinite
---
## Statement

Subparacompact spaces with the cofinite topology are countable.

## Proof

Suppose $X$ is uncountable and choose distinct $p,q\in X$. Consider the
open cover $X\setminus\{p\},X\setminus\{q\}$. In each of a sequence
of open covers refining this one choose a member containing $p$ and
one containing $q$. They must be distinct.

All these selected sets have a point in common since their complements
are countably many finite sets. That point belongs to at least two
members of every refinement in the sequence, contrary to
[subparacompactness](../properties/subparacompact.md). $\blacksquare$
