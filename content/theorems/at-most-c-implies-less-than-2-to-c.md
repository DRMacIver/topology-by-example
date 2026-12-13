---
name: A set of size at most continuum is smaller than the power set of the real line
kind: implication
hypotheses: [cardinality-at-most-c]
conclusion: cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.ltPowerContinuum_of_le_continuum
---
## Statement

If $|X| \leq \mathfrak c$, then $|X| < 2^{\mathfrak c}$.

## Proof

By Cantor's theorem, $\mathfrak c < 2^{\mathfrak c}$. $\blacksquare$
