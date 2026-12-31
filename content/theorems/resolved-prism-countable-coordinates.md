---
name: 'A countable base from countably many exceptional fibres'
kind: general
concerns:
  properties: [second-countable]
status: lean
lean: TopologyByExample.LuzinResolution.secondCountable_of_sites
---
## Statement

A subspace $K$ of the [resolved prism](resolved-prism.md) $X_E$
meeting only countably many exceptional fibres is
[second countable](../properties/second-countable.md).
No hypothesis on $E$ is needed.

## Proof

Let $S=\{x\in E:K\cap F_x\ne\varnothing\}$. On $K$ retain just
the projection $\pi$ and the coordinates $z_x$ with $x\in S$.

This is an embedding. At every point of $K$, each omitted coordinate
has a nonvanishing denominator and is continuous there as a function
of the projection. Thus the retained coordinates give the original
topology and separate points. They take values in a countable product
of second countable spaces. $\blacksquare$
