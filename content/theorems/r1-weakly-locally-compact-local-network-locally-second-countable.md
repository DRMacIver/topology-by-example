---
name: 'Local second countability in weakly locally compact $R_1$ spaces locally having a countable network'
kind: implication
hypotheses: [locally-countable-network, weakly-locally-compact, r1]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.AlphaNetwork.second_r1
---
## Statement

A [weakly locally compact](../properties/weakly-locally-compact.md)
[$R_1$](../properties/r1.md) space that
[locally has a countable network](../properties/locally-countable-network.md)
is [locally second countable](../properties/locally-second-countable.md).

## Proof

Take a compact neighbourhood $K$ of any point. It inherits the local
network condition and is Lindelöf, so it has a
[countable network](locally-countable-network-lindelof-implies-countable-network.md).
Since it also inherits $R_1$, it is
[second countable](weakly-locally-compact-r1-countable-network-implies-second-countable.md).
$\blacksquare$
