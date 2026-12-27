---
name: Nondense sequences in path connected Toronto spaces
kind: general
concerns: {properties: [toronto, t1, path-connected, contractible]}
status: lean
lean: TopologyByExample.TorontoSpace.nondense_sequence_of_full
---
## Statement

Let $X$ be an infinite [path connected](../properties/path-connected.md)
[T₁](../properties/t1.md) [Toronto space](../properties/toronto.md)
that is not [contractible](../properties/contractible.md).
For every $x\in X$ and every $S\subseteq X$ of cardinality $|X|$,
there is a sequence in $S\setminus\{x\}$ converging to $x$ whose
range is not dense in $X$.

## Proof

Choose $y\in S$ different from $x$. The subspace $S\cup\{x\}$ has
cardinality $|X|$, so it is homeomorphic to $X$ and hence path
connected. Join $x$ to $y$ in this subspace. Viewed as a path in $X$
it supplies a [nondense sequence](path-endpoint-nondense-sequence.md)
through its values other than $x$. All these values belong to $S$.
$\blacksquare$
