---
name: 'Monotonically normal strongly KC $k_1$-spaces are sequential'
kind: implication
hypotheses: [monotonically-normal, strongly-kc, k1-space]
conclusion: sequential
status: lean
lean: TopologyByExample.MonotoneContraction.sequential
---
## Statement

Every [monotonically normal](../properties/monotonically-normal.md)
[strongly KC](../properties/strongly-kc.md)
[$k_1$-space](../properties/k1-space.md) is
[sequential](../properties/sequential.md).

## Proof

For every compact subspace $K$, the inclusion of $K$ satisfies the
hypotheses of the [neighbourhood selection theorem](monotone-normality-countably-compact-neighbourhood-selection.md).
Hence $K$ is strictly Fréchet–Urysohn. Taking all the sets equal shows
that every point in the closure of a subset of $K$ is a limit of a
sequence in that subset.

Let $A$ be sequentially closed. Then $A\cap K$ is sequentially closed
in $K$, since convergence in $K$ implies convergence in the whole
space. It is therefore closed in $K$. The $k_1$ property now gives
that $A$ is closed. $\blacksquare$
