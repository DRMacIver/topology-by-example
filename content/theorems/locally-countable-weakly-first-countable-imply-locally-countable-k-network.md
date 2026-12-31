---
name: 'Countable $k$-networks on countable open neighbourhoods'
kind: implication
hypotheses: [locally-countable, weakly-first-countable]
conclusion: locally-countable-k-network
status: lean
lean: TopologyByExample.RadialMore.Weak.locallyCountableKNetwork
---
## Statement

A [locally countable](../properties/locally-countable.md),
[weakly first countable](../properties/weakly-first-countable.md) space
[locally has a countable $k$-network](../properties/locally-countable-k-network.md).

## Proof

Take the interior $S$ of a countable neighbourhood. At each $x\in S$
the traces on $S$ of the decreasing weak base sets $B_n(x)$ form a
weak base for $S$. Indeed, since $S$ is open, all sufficiently late
$B_n(x)$ lie inside $S$. A subset of $S$ therefore contains a trace
at each of its points exactly when it contains a whole weak base set
at each point, which characterises openness.

Now $S$ is countable and weakly first countable, so it has a
[countable $k$-network](countable-weakly-first-countable-implies-countable-k-network.md).
$\blacksquare$
