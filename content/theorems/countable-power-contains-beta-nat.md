---
name: Countable powers preserve containing a copy of βℕ
kind: transfer
operator: countable-power
rule: all-implies
property: contains-beta-nat
status: lean
lean: TopologyByExample.CompactHausdorff.countablePower_containsBetaNat
---
## Statement

If $X$ satisfies [containing a copy of βℕ](../properties/contains-beta-nat.md), then its [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ also satisfies containing a copy of βℕ.

## Proof

Standard coordinatewise constructions on $X^{\mathbb{N}}$ preserve the property: $\mathfrak{c}^{\aleph_0} = \mathfrak{c}$ for cardinality and weight, countable products of Cantor cubes remain Cantor cubes, embeddings into $c_0(\Gamma)$ or $\Sigma(\mathbb{R}^\Gamma)$ combine across countably many blocks (scaling the $n$-th block by $1/(n + 1)$ for $c_0$), and the diagonal embeds $X$ into $X^{\mathbb{N}}$. $\blacksquare$
