---
name: "Local compactness bounds covering dimension for real vector topologies"
kind: implication
hypotheses: [real-tvs-topology, weakly-locally-compact]
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.VectorRecognition.finite_of_weak
---
## Statement

A [weakly locally compact](../properties/weakly-locally-compact.md)
[real topological vector space](../properties/real-tvs-topology.md)
has [finite covering dimension](../properties/finite-dimensional.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is a
Hausdorff real topological vector space. Each compact neighbourhood
projects to a compact neighbourhood since the projection is open. By
Riesz's theorem this quotient has finite algebraic dimension, so
coordinates identify it with $\mathbb R^n$ for some $n$.

The closed unit ball has finite covering dimension, say at most $d$,
since for the maximum norm it is a finite product of compact intervals.
The same bound works for every closed ball of positive radius.
For each integer $k\geq 0$, shrink a given finite open cover on the closed
ball of radius $k+1$ so that each point belongs to at most $d+1$ members.
Restrict this shrinking to the open shell $k-1<\lVert x\rVert<k+1$.
Unite the resulting open sets with the same index over all shells.
Every point belongs to at most two shells, so the resulting shrinking
has multiplicity at most $2(d+1)$. Finally,
[covering dimension is unchanged by the quotient](kolmogorov-quotient-covering-dimension.md). $\blacksquare$
