---
name: Scattered T₁ spaces are sober
kind: implication
hypotheses: [t1, scattered]
conclusion: sober
status: lean
lean: TopologyByExample.HarvestedImplications.sober_of_t1_scattered
---
## Statement

Every [scattered](../properties/scattered.md) [T₁](../properties/t1.md)
space is [sober](../properties/sober.md).

## Proof

A nonempty irreducible closed set $F$ has an isolated point $x$ by scatteredness.
Then $\{x\}$ is open in $F$ and closed by T₁. If $F$ contained another point,
$\{x\}$ and $F\setminus\{x\}$ would be two proper closed sets covering $F$.
Thus $F=\{x\}$ and $x$ is its unique generic point. $\blacksquare$
