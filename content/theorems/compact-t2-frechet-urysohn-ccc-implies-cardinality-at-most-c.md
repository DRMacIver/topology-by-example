---
name: Compact Hausdorff Fréchet–Urysohn ccc spaces have cardinality at most continuum
kind: implication
hypotheses: [compact, t2, frechet-urysohn, countable-chain-condition]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_frechetUrysohn_ccc_cardAtMostContinuum
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [Fréchet–Urysohn](../properties/frechet-urysohn.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) has [cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

Since Fréchet–Urysohn spaces have countable tightness, the space has a dense subset $D$ of cardinality at most $\mathfrak{c}$. Every point of $X$ is the limit of a sequence in $D$, and uniqueness of sequential limits in a Hausdorff space yields an injection into $D^{\mathbb{N}}$, giving $|X| \le \mathfrak{c}^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
