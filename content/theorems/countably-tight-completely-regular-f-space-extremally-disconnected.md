---
name: Countably tight completely regular F-spaces are extremally disconnected
kind: implication
hypotheses: [completely-regular, countable-tightness, f-space]
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.TightCozero.extremal
---
## Statement

A [completely regular](../properties/completely-regular.md)
[countably tight](../properties/countable-tightness.md)
[F-space](../properties/f-space.md) is
[extremally disconnected](../properties/extremally-disconnected.md).

## Proof

Let $U$ be open and put $V=X\setminus\overline U$.
A point common to the closures of $U$ and $V$ would also belong
to the closures of [cozero subsets](countable-tightness-cozero-witness.md)
of $U$ and $V$, respectively. This is impossible because disjoint
cozero sets in an F-space have disjoint closures. Hence $V$ is
closed, so $\overline U$ is open. $\blacksquare$
