---
name: Local countability of $\Delta$-spaces with local countable networks under CH
kind: implication
hypotheses: [locally-countable-network, delta-set-space]
conclusion: locally-countable
axioms: [ch]
status: lean
lean: TopologyByExample.LocallyCountableNetwork.countable_of_ch_delta
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
A [$\Delta$-space](../properties/delta-set-space.md) that
[locally has a countable network](../properties/locally-countable-network.md)
is [locally countable](../properties/locally-countable.md).

## Proof

At each point take a neighbourhood $N$ with a countable network.
Since $N$ [inherits the $\Delta$ property](delta-set-space-continuous-injections.md),
its cardinality is [less than the continuum](countable-network-delta-set-space-imply-cardinality-less-than-c.md).
Under CH it is therefore [countable](ch-cardinality-less-than-c-implies-countable.md).
$\blacksquare$
