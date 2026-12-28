---
name: A nonempty compact set of countable character in an almost P-space gives a compact neighbourhood
kind: implication
hypotheses: [almost-p-space, has-compact-set-of-countable-character]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.AlmostPSpace.not_nowhereLocallyCompact
---
## Statement

In an [almost P-space](../properties/almost-p-space.md) with a
[nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md),
some point has a [compact neighbourhood](../properties/nowhere-locally-compact.md).

## Proof

Let $K$ be such a compact set and take a countable open outer base
$U_0,U_1,\ldots$ for $K$. The intersection $L=\bigcap_n U_n$ is compact.
Indeed, from any open cover of $L$ choose finitely many members covering
$K$. Their union contains some $U_n$, so it covers $L$.

As a nonempty $G_\delta$, the compact set $L$ has nonempty interior.
$\blacksquare$
