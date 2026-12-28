---
name: 'Convergent selections in W-spaces'
kind: general
status: lean
lean: TopologyByExample.HomogeneousSigma.convergent_selection
concerns:
  properties: [w-space, countable-strong-fan-tightness]
---
## Statement

Suppose $X$ is a [$W$-space](../properties/w-space.md).
For any sequence of subsets $D_n$ and any $x\in\bigcap_n\overline{D_n}$,
one can choose $x_n\in D_n$ with $x_n\to x$.

## Proof

Play the winning neighbourhood strategy at $x$. At stage $n$
the proposed neighbourhood meets $D_n$, so choose $x_n$ in
the intersection. These replies follow the strategy's requirements
at every stage and hence converge to $x$. $\blacksquare$
