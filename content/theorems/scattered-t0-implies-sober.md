---
name: Scattered T₀ spaces are sober
kind: implication
hypotheses: [scattered, t0]
conclusion: sober
status: lean
lean: TopologyByExample.soberSpace_of_scatteredSpace
---
## Statement

Every [scattered](../properties/scattered.md) [T₀](../properties/t0.md)
space is [sober](../properties/sober.md).

## Proof

Let $F$ be a nonempty irreducible closed set. Choose a point $x$ isolated
in $F$ and an open set $W$ with $W\cap F=\{x\}$. Every open set meeting
$F$ also meets $W$ in $F$ by irreducibility, so it contains $x$.
Thus $F=\overline{\{x\}}$, and the generic point is unique by T₀.
$\blacksquare$
