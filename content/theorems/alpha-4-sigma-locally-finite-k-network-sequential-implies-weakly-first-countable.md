---
name: A countable weak base from a $k$-network and $\alpha_4$
kind: implication
hypotheses: [alpha-4, sigma-locally-finite-k-network, sequential]
conclusion: weakly-first-countable
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.weak
lean_proof: "@TopologyByExample.SigmaLocallyFiniteKNetwork.weak X t h1 h2 h3"
---
## Statement

A [sequential](../properties/sequential.md) [$\alpha_4$](../properties/alpha-4.md)
space with a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is [weakly first countable](../properties/weakly-first-countable.md).

## Proof

Use the decreasing sets $B_n(x)$ from the
[proof of $\alpha_1$](alpha-4-sigma-locally-finite-k-network-implies-alpha-1.md).
Every open set contains some $B_n(x)$ at each of its points $x$.

Conversely, suppose $U$ satisfies this condition. If a sequence in
$X\setminus U$ converged to $x\in U$, choose $B_n(x)\subseteq U$.
An infinite range would be a countably infinite set converging to $x$,
hence almost contained in $B_n(x)$. A finite range would contain some
point belonging to every neighbourhood of $x$, since otherwise a finite
intersection of neighbourhoods would miss the range. Such a point also
belongs to $B_n(x)$. Both cases are impossible, so $U$ is open by
sequentiality. $\blacksquare$
