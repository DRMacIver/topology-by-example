---
name: Countable powers preserve weight at most continuum
kind: transfer
operator: countable-power
rule: all-implies
property: weight-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.countablePower_weightAtMostContinuum
---
## Statement

If $X$ satisfies [weight at most continuum](../properties/weight-at-most-c.md), then its [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ also satisfies weight at most continuum.

## Proof

Standard coordinatewise constructions on $X^{\mathbb{N}}$ preserve the property: $\mathfrak{c}^{\aleph_0} = \mathfrak{c}$ for cardinality and weight, countable products of Cantor cubes remain Cantor cubes, embeddings into $c_0(\Gamma)$ or $\Sigma(\mathbb{R}^\Gamma)$ combine across countably many blocks (scaling the $n$-th block by $1/(n + 1)$ for $c_0$), and the diagonal embeds $X$ into $X^{\mathbb{N}}$. $\blacksquare$
