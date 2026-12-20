---
name: '$k_3$-spaces with a σ-locally finite network are sequential'
kind: implication
hypotheses: [k3-space, sigma-locally-finite-network]
conclusion: sequential
status: lean
lean: TopologyByExample.NetworkCompactTests.sequential
---
## Statement

Every [$k_3$-space](../properties/k3-space.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [sequential](../properties/sequential.md).

## Proof

Let $A$ be a nonclosed subset of such a space $X$. By the $k_3$ property
there is a compact Hausdorff subspace $K$ in which $A \cap K$ is not closed.
Since [$K$ is metrizable](sigma-locally-finite-network-compact-hausdorff-subspaces.md),
we can pick a point $x$ in the closure of $A \cap K$ in $K$ but outside $A$ and, for each
$n \geq 1$, a point $a_n \in A \cap K$ at distance less than $1/n$ from $x$.
Then $a_n \to x$ in $K$ and hence in $X$. Thus $A$ fails to contain a limit
of a sequence of its points. $\blacksquare$
