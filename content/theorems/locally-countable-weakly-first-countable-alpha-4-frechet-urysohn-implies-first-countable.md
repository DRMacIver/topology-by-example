---
name: First countability from weak bases on countable neighbourhoods
kind: implication
hypotheses: [weakly-first-countable, locally-countable, alpha-4, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.firstCountable_of_locallyCountable
lean_proof: "@TopologyByExample.RadialMore.Weak.firstCountable_of_locallyCountable X t h1 h2 h3 h4"
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[weakly first countable](../properties/weakly-first-countable.md)
[$\alpha_4$](../properties/alpha-4.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space is
[first countable](../properties/first-countable.md).

## Proof

Fix $x$ and a countable open neighbourhood $U$ of $x$. Decreasing
weak bases restrict to $U$, since at each point of $U$ all sufficiently
late basic sets lie inside $U$. The $\alpha_4$ property also passes to
$U$, as the witnessing set comes from the union of the given sets.
Hence $U$ has a [countable $k$-network](countable-weakly-first-countable-implies-countable-k-network.md),
which is σ-locally finite by taking one member per layer.

The Fréchet–Urysohn property passes to subspaces, so $U$ is
[first countable](alpha-4-sigma-locally-finite-k-network-frechet-urysohn-implies-first-countable.md).
A countable neighbourhood base at $x$ in $U$ is one in the whole space
because $U$ is open. $\blacksquare$
