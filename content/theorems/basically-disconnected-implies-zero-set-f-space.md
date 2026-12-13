---
name: Basically disconnected spaces are F-spaces in the zero-set sense
kind: implication
hypotheses: [basically-disconnected]
conclusion: zero-set-f-space
status: lean
lean: TopologyByExample.basicallyDisconnected_zeroSetF
---
## Statement

Every [basically disconnected](../properties/basically-disconnected.md) space
is an [F-space in the zero-set sense](../properties/zero-set-f-space.md).

## Proof

Let $U,V$ be disjoint cozero sets. Since $V$ is open, it misses $\overline{U}$.
The sets $\overline{U}$ and $X \setminus \overline{U}$ are clopen, so each is
the zero set of the characteristic function of the other. They contain
$U$ and $V$ respectively. $\blacksquare$
