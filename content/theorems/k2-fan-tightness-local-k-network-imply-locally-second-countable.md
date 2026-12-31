---
name: 'Local second countability from fan tightness and compact generation'
kind: implication
hypotheses: [k2-space, countable-fan-tightness, locally-countable-k-network]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.locallySecondCountable_of_generated
---
## Statement

A [compactly generated](../properties/k2-space.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
that [locally has a countable $k$-network](../properties/locally-countable-k-network.md)
is [locally second countable](../properties/locally-second-countable.md).

## Proof

At a given point let $V$ be the interior of a neighbourhood with
a countable $k$-network. Taking traces on $V$ gives a countable
$k$-network there, since compact subsets remain compact in the
neighbourhood. This network is
[σ-locally finite](countable-k-network-implies-sigma-locally-finite-k-network.md).

The [first countability argument](k2-fan-tightness-k-network-imply-first-countable.md)
applies on $V$. Indeed, [fan tightness passes to subspaces](fan-tightness-hereditary.md)
and every open subspace of $V$ is open in the ambient space, hence
[compactly coherent](k2-open-subspace-compact-test.md). First countability
and the countable $k$-network now give a
[countable base](first-countable-countable-k-network-implies-second-countable.md)
on $V$. $\blacksquare$
