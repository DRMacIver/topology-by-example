---
name: 'Completely normal strongly KC $k_1$-spaces are sequential'
kind: implication
hypotheses: [completely-normal, strongly-kc, k1-space]
conclusion: sequential
status: lean
lean: TopologyByExample.Alpha.sequential_of_compactlyCoherent_stronglyKC
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[strongly KC](../properties/strongly-kc.md)
[$k_1$-space](../properties/k1-space.md) is
[sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed and $K$ a compact subspace. Then
$A\cap K$ is sequentially closed in $K$ since a sequence converging
in $K$ also converges in the whole space. The subspace $K$ inherits
complete normality. Its countably compact subsets are countably compact
in the whole space and thus closed, so $K$ is strongly KC. The
[countably compact case](completely-normal-strongly-kc-countably-compact-implies-frechet.md)
makes $K$ Fréchet–Urysohn. Thus $A\cap K$ is closed in $K$. As this
holds for every compact $K$, the $k_1$ property gives that $A$ is
closed. $\blacksquare$
