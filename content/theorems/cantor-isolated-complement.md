---
name: Adjoining isolated points and Cantor sets
kind: general
concerns: {properties: [contains-cantor-set]}
status: lean
lean: TopologyByExample.ContainsCantorSet.iff_isolated_complement
---
## Statement

If $X$ is a subspace of $Y$ and every point outside $X$ is isolated,
then $Y$ [contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

An isolated point remains isolated in every subspace containing it.
Since the Cantor set has no isolated points, any copy in $Y$ lies in $X$.
Conversely a copy in $X$ is also a copy in $Y$. $\blacksquare$
