---
name: First countability from a $k$-network and $\alpha_4$
kind: implication
hypotheses: [alpha-4, sigma-locally-finite-k-network, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.firstCountable
lean_proof: "@TopologyByExample.SigmaLocallyFiniteKNetwork.firstCountable X t h1 h2 h3"
---
## Statement

A [Fréchet–Urysohn](../properties/frechet-urysohn.md)
[$\alpha_4$](../properties/alpha-4.md) space with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is [first countable](../properties/first-countable.md).

## Proof

At each $x$ use the decreasing sets $B_n(x)$ constructed in the
[proof of $\alpha_1$](alpha-4-sigma-locally-finite-k-network-implies-alpha-1.md).
Every neighbourhood of $x$ contains some $B_n(x)$. If any $B_n(x)$
failed to be a neighbourhood, the Fréchet–Urysohn property would give
a sequence in its complement converging to $x$. An infinite range
would be almost contained in $B_n(x)$. A finite range would meet the
intersection of all neighbourhoods of $x$, since otherwise finitely
many neighbourhoods would have intersection disjoint from the range.
That intersection of all neighbourhoods is contained in $B_n(x)$, so
both cases give a contradiction. $\blacksquare$
