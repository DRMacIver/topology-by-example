---
name: Locally countable pseudonormal R₀ spaces are regular
kind: implication
hypotheses: [pseudonormal, r0, locally-countable]
conclusion: regular
status: lean
lean: TopologyByExample.QuotientCoherence.regular_of_locallyCountable
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[pseudonormal](../properties/pseudonormal.md) [$R_0$](../properties/r0.md)
space is [regular](../properties/regular.md).

## Proof

Let $x$ lie outside a closed set $F$. By $R_0$ every neighbourhood of
$x$ contains $C=\overline{\{x\}}$. Applying this to a countable
neighbourhood shows that $C$ is countable. Applying it to $X\setminus F$
shows that $C$ misses $F$. Pseudonormality gives disjoint open
neighbourhoods of $C$ and $F$, which also separate $x$ from $F$.
$\blacksquare$
