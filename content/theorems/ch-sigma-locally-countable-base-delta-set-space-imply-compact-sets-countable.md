---
name: Compact subsets of $\Delta$-spaces with a σ-locally countable base under CH
kind: implication
hypotheses: [sigma-locally-countable-base, delta-set-space]
conclusion: compact-sets-countable
axioms: [ch]
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.compactSets_of_ch_delta
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
In a [$\Delta$-space](../properties/delta-set-space.md) with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md),
[every compact subset is countable](../properties/compact-sets-countable.md).

## Proof

Let $K$ be compact. Restricting each level of the base to $K$ gives
a σ-locally countable base there. Since $K$ is weakly Lindelöf, it is
[second countable](sigma-locally-countable-base-weakly-lindelof-imply-second-countable.md).
It also [inherits the $\Delta$ property](delta-set-space-continuous-injections.md).
The countable network therefore gives
[$|K|<\mathfrak c$](countable-network-delta-set-space-imply-cardinality-less-than-c.md),
which [implies countability under CH](ch-cardinality-less-than-c-implies-countable.md).
$\blacksquare$
