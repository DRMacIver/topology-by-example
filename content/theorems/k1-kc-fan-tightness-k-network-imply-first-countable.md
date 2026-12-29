---
name: 'First countability from fan tightness in compactly coherent KC spaces'
kind: implication
hypotheses: [k1-space, kc-space, countable-fan-tightness, sigma-locally-finite-k-network]
conclusion: first-countable
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.firstCountable_of_coherent
---
## Statement

Every [compactly coherent](../properties/k1-space.md)
[KC](../properties/kc-space.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
and a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is [first countable](../properties/first-countable.md).

## Proof

The [compact test on open subspaces](k1-kc-open-subspace-compact-test.md)
allows us to use the [finite selection lemma](compact-covers-finite-selections.md).
For an open $U$ and sets $D_n$ eventually containing each compact
subset of $U$, fix $x\in U$ and take $m$ from that lemma. If
$x$ belongs to no $\operatorname{int}D_n$, then fan tightness selects
finite subsets of $X\setminus D_{n+m}$ with $x$ in the closure of
their union. This contradicts the lemma. Thus the interiors cover $U$
and the [first countability criterion](compact-covers-k-network-first-countable.md)
applies. $\blacksquare$
