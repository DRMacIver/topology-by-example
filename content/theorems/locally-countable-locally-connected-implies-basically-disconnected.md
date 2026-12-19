---
name: Locally countable locally connected spaces are basically disconnected
kind: implication
hypotheses: [locally-countable, locally-connected]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.LocallyCountableSpace.basicallyDisconnected_of_locallyConnected
---
## Statement

Every locally countable, locally connected space is basically disconnected.

## Proof

Let $f$ be a continuous real-valued function. At each point choose a connected
neighbourhood inside a countable neighbourhood. Its image under $f$ is a
countable connected subset of the real line, hence a singleton. Thus $f$ is
locally constant. Both its zero set and its cozero set are open, so the
cozero set is its own closure. $\blacksquare$
