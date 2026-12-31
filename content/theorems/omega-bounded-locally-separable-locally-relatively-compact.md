---
name: 'Closed compact neighbourhoods in locally separable $\omega$-bounded spaces'
kind: implication
hypotheses: [locally-separable, omega-bounded]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.AlphaNetwork.relative_of_omega
---
## Statement

Every [locally separable](../properties/locally-separable.md)
[$\omega$-bounded](../properties/omega-bounded.md) space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

At a point $x$ choose a separable neighbourhood $U$ and a countable
dense subset $D$ of $U$. The ambient closure of $D$ is compact by
$\omega$-boundedness and contains $U$. It is therefore a closed compact
neighbourhood of $x$. $\blacksquare$
