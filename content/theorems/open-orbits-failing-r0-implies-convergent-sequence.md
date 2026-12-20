---
name: Open orbits and asymmetric specialisation force a nontrivial convergent sequence
kind: implication
hypotheses: [open-orbits, ~r0]
conclusion: has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.OrbitSequences.sequence
---
## Statement

A space with [open homeomorphism orbits](../properties/open-orbits.md)
failing [R₀](../properties/r0.md) has a
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Choose $x\in\overline{\{y\}}$ with $y\notin\overline{\{x\}}$.
The orbit of $x$ is open, so it contains $y$. Thus some homeomorphism
$h$ takes $x$ to $y$. The [forward iterates](open-orbit-specialisation-chain.md)
of $x$ are distinct and converge to $x$. $\blacksquare$
