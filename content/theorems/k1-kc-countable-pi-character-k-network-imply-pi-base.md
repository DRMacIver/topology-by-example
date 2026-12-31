---
name: 'A σ-locally finite $\pi$-base from $\pi$-character in compactly coherent KC spaces'
kind: implication
hypotheses: [k1-space, kc-space, countable-pi-character, sigma-locally-finite-k-network]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.piBase_of_coherent
---
## Statement

A [compactly coherent](../properties/k1-space.md) [KC](../properties/kc-space.md)
space with [countable $\pi$-character](../properties/countable-pi-character.md)
and a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Let $U$ be nonempty and open, and suppose the sets $D_n$ eventually
contain each compact subset of $U$. Choose $x\in U$ and a countable
local $\pi$-base $(V_n)$ at $x$, allowing repetitions. Open subspaces
are [compactly coherent](k1-kc-open-subspace-compact-test.md), so the
[finite selection lemma](compact-covers-finite-selections.md) gives an
index $m$.

If every $D_n$ has empty interior, choose a point of
$V_n\setminus D_{n+m}$ for each $n$. The set of chosen points meets
every neighbourhood of $x$, contradicting the lemma. Some $D_n$ has
nonempty interior, as required by the
[$\pi$-base criterion](compact-covers-k-network-pi-base.md).
$\blacksquare$
