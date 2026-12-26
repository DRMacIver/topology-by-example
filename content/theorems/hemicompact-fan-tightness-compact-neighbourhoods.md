---
name: Compact neighbourhoods from hemicompactness and countable fan tightness
kind: implication
hypotheses: [k1-space, hemicompact, countable-fan-tightness]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.FanTightness.weaklyLocallyCompact_of_hemicompact
---
## Statement

Every [hemicompact](../properties/hemicompact.md)
[$k_1$-space](../properties/k1-space.md) with
[countable fan tightness](../properties/countable-fan-tightness.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Choose increasing compact sets $K_n$ so that each compact set is
contained in some $K_n$. Each compact set meets only finitely many of
the sets $X\setminus K_n$. This family is therefore
[locally finite](compact-finite-families-fan-tightness.md). At every
point some neighbourhood misses $X\setminus K_n$ for all sufficiently
large $n$. Each corresponding $K_n$ is a compact neighbourhood.
$\blacksquare$
