---
name: From $\alpha_4$ to $\alpha_1$ on countable neighbourhoods
kind: implication
hypotheses: [weakly-first-countable, locally-countable, alpha-4]
conclusion: alpha-1
status: lean
lean: TopologyByExample.RadialMore.Weak.alphaOne_of_locallyCountable
lean_proof: "@TopologyByExample.RadialMore.Weak.alphaOne_of_locallyCountable X t h1 h2 h3"
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[weakly first countable](../properties/weakly-first-countable.md)
[$\alpha_4$](../properties/alpha-4.md) space is [$\alpha_1$](../properties/alpha-1.md).

## Proof

Fix $x$ and a countable open neighbourhood $U$ of $x$. Decreasing
weak bases restrict to $U$, since at each point of $U$ all sufficiently
late basic sets lie inside $U$. The $\alpha_4$ property also passes to
$U$, as the witnessing set comes from the union of the given sets.
Hence $U$ has a [countable $k$-network](countable-weakly-first-countable-implies-countable-k-network.md),
which is σ-locally finite by taking one member per layer.

It follows that $U$ is [$\alpha_1$](alpha-4-sigma-locally-finite-k-network-implies-alpha-1.md).
Intersect each of the given countably infinite sets converging to $x$
with $U$, losing only finitely many points from each. The set witnessing
$\alpha_1$ for these intersections still converges to $x$ in the whole
space and contains almost all of every original set. $\blacksquare$
