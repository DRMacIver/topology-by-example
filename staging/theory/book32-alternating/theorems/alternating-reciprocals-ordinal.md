---
name: The alternating reciprocal subset is homeomorphic to the ordinal space below omega times two
kind: general
status: lean
lean: TopologyByExample.TwoOmegaSum.alternatingHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 3, p. 60'}
---
## Statement

The real subspace
$$S=\{1/n:n\geq1\}\cup\{1+1/n:n\geq1\}$$
is homeomorphic to the [ordinal space $[0,\omega\cdot2)$](../spaces/countable-limit-ordinal/index.md).
In particular, the point $1\in S$ is the limit of the translated reciprocals;
it is not isolated.

## Proof

Write $S=L\cup U$, where
$$L=\{1/n:n\geq2\},\qquad U=\{1\}\cup\{1+1/n:n\geq1\}.$$
The cut at $3/4$ separates these subsets into open and closed summands.
The lower summand $L$ is an embedded discrete copy of $\mathbb N$, obtained
by deleting the first point of the reciprocal sequence. Translation by $1$
identifies $U$ with the convergent reciprocal sequence together with its limit.
Thus $S$ is homeomorphic to $\mathbb N\sqcup[0,\omega]$.

In $[0,\omega\cdot2)$, the compact initial segment $[0,\omega]$ and the
remaining points $\omega+n+1$, for $n\in\mathbb N$, are disjoint open
summands. Every point of the second summand is a successor ordinal and hence
isolated. The map that is the identity on $[0,\omega]$ and sends $n$ to
$\omega+n+1$ identifies $[0,\omega]\sqcup\mathbb N$ with the whole ordinal
space. Combining this map with the preceding decomposition proves the result.
$\blacksquare$
