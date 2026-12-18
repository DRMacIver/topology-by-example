---
name: Basically disconnected scattered T₁ spaces satisfying the countable chain condition are extremally disconnected
kind: implication
hypotheses: [t1, scattered, basically-disconnected, countable-chain-condition]
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.CozeroMore.scattered_ccc_extremallyDisconnected
---
## Statement

Every [basically disconnected](../properties/basically-disconnected.md)
[scattered](../properties/scattered.md) [T₁](../properties/t1.md) space
satisfying the [countable chain condition](../properties/countable-chain-condition.md)
is [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

The set $I$ of isolated points is dense, and
[every subset of it is cozero](t1-scattered-countable-chain-condition-implies-cozero-complemented.md).
For each open set $U$, the trace $I\cap U$ is dense in $U$. Its closure
is open by basic disconnectedness, and this closure is precisely
$\overline U$. $\blacksquare$
