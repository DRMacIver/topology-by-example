---
name: Markov Rothberger spaces are $\sigma$-compact
kind: implication
hypotheses: [markov-rothberger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.sigmaCompact_of_markovRothberger
---
## Statement

Every Markov Rothberger space is $\sigma$-compact.

## Proof

The empty space is compact. Otherwise take a sequence of
[point targets](markov-rothberger-point-targets.md) $a_n$.
The intersection $K_n$ of the neighbourhoods of $a_n$ is compact.
Indeed, any open cover of $K_n$ has a member containing $a_n$, and that
member contains $K_n$. The sets $K_n$ cover the space. $\blacksquare$
