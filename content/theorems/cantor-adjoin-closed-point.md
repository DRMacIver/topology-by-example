---
name: Adjoining a closed point and Cantor sets
kind: general
concerns: {properties: [contains-cantor-set]}
status: lean
lean: TopologyByExample.ContainsCantorSet.iff_one_point
---
## Statement

Let $X$ be an open subspace of $Y$ with at most one point outside $X$.
Then $Y$ [contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

A Cantor set in $Y$ must meet $X$, so the
[open trace theorem](cantor-open-trace.md) supplies a Cantor set in $X$.
The converse follows by inclusion. $\blacksquare$
