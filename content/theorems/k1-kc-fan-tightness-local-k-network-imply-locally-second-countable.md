---
name: 'Local second countability from fan tightness in compactly coherent KC spaces'
kind: implication
hypotheses: [k1-space, kc-space, countable-fan-tightness, locally-countable-k-network]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.locallySecondCountable_of_coherent
---
## Statement

A [compactly coherent](../properties/k1-space.md) [KC](../properties/kc-space.md)
space with [countable fan tightness](../properties/countable-fan-tightness.md)
that [locally has a countable $k$-network](../properties/locally-countable-k-network.md)
is [locally second countable](../properties/locally-second-countable.md).

## Proof

Take the interior $V$ of a neighbourhood with a countable $k$-network.
The traces give a countable $k$-network on $V$, since compact subsets
remain compact in the neighbourhood. This network is
[σ-locally finite](countable-k-network-implies-sigma-locally-finite-k-network.md).

The open subspace $V$ is [compactly coherent](k1-kc-open-subspace-compact-test.md)
and inherits both the KC property and
[fan tightness](fan-tightness-hereditary.md). Hence it is
[first countable](k1-kc-fan-tightness-k-network-imply-first-countable.md).
The countable $k$-network then gives a
[countable base](first-countable-countable-k-network-implies-second-countable.md).
$\blacksquare$
