---
name: Basically disconnected spaces are cozero complemented
kind: implication
hypotheses: [basically-disconnected]
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.basicallyDisconnected_cozeroComplemented
---
## Statement

Every [basically disconnected](../properties/basically-disconnected.md)
space is [cozero complemented](../properties/cozero-complemented.md).

## Proof

For a cozero set $U$, take $V = X \setminus \overline{U}$. This set is
clopen, so its characteristic function is continuous and has cozero set $V$.
It is disjoint from $U$, and the closure of $U \cup V$ contains both
$\overline{U}$ and $V$. $\blacksquare$
