---
name: Connectedness of a finitely punctured torus
order: 1
status: lean
lean: TopologyByExample.PuncturedTori.connected
---
## Statement

Each [summand](../index.md) $T_n$ is connected.

## Proof

The punctured circle $S^1\setminus\{1\}$ is connected and dense in
the [circle](../../circle/index.md). Thus
$(S^1\setminus\{1\})\times S^1$ is connected and dense in $T$.
Every $T_n$ lies between this set and its closure. $\blacksquare$
