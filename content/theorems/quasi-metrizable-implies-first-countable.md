---
name: Every quasi-metrizable space is first countable
kind: implication
hypotheses: [quasi-metrizable]
conclusion: first-countable
status: lean
lean: TopologyByExample.QuasiMetrizableSpace.firstCountable
---
## Statement

Every [quasi-metrizable](../properties/quasi-metrizable.md) space is [first countable](../properties/first-countable.md).

## Proof

At each point take the forward balls of radii $1/(n+1)$ for $n\in\mathbb N$. $\blacksquare$
