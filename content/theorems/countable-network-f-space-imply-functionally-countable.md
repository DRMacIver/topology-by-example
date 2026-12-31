---
name: F-spaces with countable networks are functionally countable
kind: implication
hypotheses: [countable-network, f-space]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FSpace.functionallyCountable_of_countableNetwork
---
## Statement

Every [F-space](../properties/f-space.md) with a
[countable network](../properties/countable-network.md) is
[functionally countable](../properties/functionally-countable.md).

## Proof

Fix a countable network $\mathcal N$ and a continuous $f:X\to\mathbb R$.
At any point $x$ choose an open neighbourhood on which $f$ attains
[a minimum or maximum at $x$](f-space-real-local-extrema.md).
Some $N\in\mathcal N$ contains $x$ and lies in that neighbourhood.
Then $f(x)$ is the minimum or maximum of $f(N)$. Each network
member contributes at most two such values, so $f(X)$ is countable.
$\blacksquare$
