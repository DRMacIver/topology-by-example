---
name: 'Almost discrete $T_1$ spaces are monotonically normal'
kind: implication
hypotheses: [almost-discrete, t1]
conclusion: monotonically-normal
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.monotonicallyNormal
cross_ids:
  pi-base: [T000674]
---
## Statement

Every almost discrete $T_1$ space is monotonically normal.

## Proof

At each isolated point choose its singleton, and at the unique
nonisolated point keep the given open neighbourhood. If two chosen
sets meet and the points are distinct, at least one is isolated and
belongs to the neighbourhood given at the other point. $\blacksquare$
