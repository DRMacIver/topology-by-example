---
name: 'Diamond refutes the two-column principle with coded initial families'
kind: general
status: lean
lean: TopologyByExample.CohenAndRandomTopology.not_cohenTwoColumns_of_diamond
axiom_implication:
  hypothesis: diamond
  conclusion: ~cohen-two-columns
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 19
- source: juhasz-soukup-szentmiklossy-1996-cohen
  locator: Lemma 4.9 and Theorem 4.11
---
## Statement

[The diamond principle $\diamondsuit$](../axioms/diamond.md) implies the failure of the [two-column principle with coded initial families](../axioms/cohen-two-columns.md).

## Proof

Under $\diamondsuit$, [Fedorchuk’s compactum](../spaces/fedorchuk-compactum/index.md) $X$ is [compact](../spaces/fedorchuk-compactum/compact.md), [Hausdorff](../spaces/fedorchuk-compactum/t2.md), [hereditarily separable](../spaces/fedorchuk-compactum/hereditarily-separable.md) (hence separable), and of cardinality greater than $\mathfrak{c}$ (failing [cardinality at most continuum](../spaces/fedorchuk-compactum/cardinality-at-most-c.md)). Because $X$ is [completely normal](../spaces/fedorchuk-compactum/completely-normal.md) and [no completely normal space contains a copy of $\beta\mathbb{N}$](contains-beta-nat-implies-not-completely-normal.md), $X$ contains no copy of $\beta\mathbb{N}$. Under the two-column principle with coded initial families, [every separable compact Hausdorff space of cardinality greater than $\mathfrak{c}$ contains a copy of $\beta\mathbb{N}$](cohen-large-separable-compactum-contains-beta-nat.md). Therefore $\diamondsuit$ refutes the two-column principle with coded initial families. $\blacksquare$
