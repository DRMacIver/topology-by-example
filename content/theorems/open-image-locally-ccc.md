---
name: "The local countable chain condition under open continuous surjections"
kind: general
concerns: {properties: [locally-ccc, countable-chain-condition]}
status: lean
lean: TopologyByExample.LocallyCCCSpace.image
---
## Statement

Let $f\colon X\to Y$ be a continuous open surjection.
If $X$ satisfies [the local countable chain condition](../properties/locally-ccc.md), then $Y$ satisfies [the local countable chain condition](../properties/locally-ccc.md).

## Proof

Given $y\in Y$, take $x$ with $f(x)=y$. Since $f$ is open,
the image of every neighbourhood of $x$ is a neighbourhood of $y$.
Choose a neighbourhood of $x$ satisfying the countable chain
condition. In its image every disjoint family of nonempty relatively open
sets pulls back to a disjoint family of nonempty relatively open sets
in the chosen neighbourhood. Thus the family is countable. $\blacksquare$
