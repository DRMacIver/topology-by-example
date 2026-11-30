---
name: An injective sequence converges to every point
status: lean
lean: TopologyByExample.CofiniteTopology.tendsto_of_injective
order: 6
---
## Statement

Let $(u_k)$ be a sequence in $X$ with $u_j \ne u_k$ for $j \ne k$. Then
$u_k \to x$ for every $x \in X$.

## Proof

Each value is taken by at most one term, so this is a case of the result that
[a sequence taking each value finitely often converges to every point](finite-fibres-converge.md).
$\blacksquare$
