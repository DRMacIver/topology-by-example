---
name: 'Noetherian spaces are basically disconnected'
kind: implication
hypotheses: [noetherian]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.basicallyDisconnected_noetherian
---
## Statement

Noetherian spaces are basically disconnected.

## Proof

Write a cozero set as $U=\{x:f(x)\ne 0\}$ with $f$ continuous and real-valued. Every subset of a
Noetherian space is compact, so $f(U)$ is compact and hence closed in the real line. Now
$U=f^{-1}(f(U))$ is closed. Its closure is therefore the open set $U$ itself. $\blacksquare$
