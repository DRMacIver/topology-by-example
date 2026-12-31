---
name: 'Local second countability in locally compact locally Hausdorff spaces locally having a countable network'
kind: implication
hypotheses: [locally-countable-network, locally-compact, locally-hausdorff]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.AlphaNetwork.second_chart
---
## Statement

A [locally compact](../properties/locally-compact.md)
[locally Hausdorff](../properties/locally-hausdorff.md) space that
[locally has a countable network](../properties/locally-countable-network.md)
is [locally second countable](../properties/locally-second-countable.md).

## Proof

Each point has a compact neighbourhood contained in a Hausdorff
neighbourhood. This compact subspace inherits the local network
condition and is Lindelöf, hence has a
[countable network](locally-countable-network-lindelof-implies-countable-network.md).
It is therefore [second countable](compact-hausdorff-countable-network-second-countable.md).
$\blacksquare$
