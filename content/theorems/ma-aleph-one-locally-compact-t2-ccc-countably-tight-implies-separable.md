---
name: 'Under $\mathsf{MA}(\aleph_1)$, locally compact Hausdorff ccc countably tight spaces are separable'
kind: implication
hypotheses: [locally-compact, t2, countable-tightness, countable-chain-condition]
conclusion: separable
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.maAlephOne_locallyCompact_t2_ccc_countablyTight_separable
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
Every [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space with [countable tightness](../properties/countable-tightness.md)
and the [countable chain condition](../properties/countable-chain-condition.md)
is [separable](../properties/separable.md).

## Proof

Let $X$ be such a space. Every nonempty open set in $X$ contains a nonempty
open set $U$ with compact closure. The subspace $U$ inherits the countable
chain condition by openness, and $\overline U$ inherits it by density of
$U$. Indeed, intersecting a disjoint family of nonempty relatively open
sets with $U$ preserves disjointness and nonemptiness. Countable tightness
passes to all subspaces. Thus the [compact case](ma-aleph-one-compact-t2-ccc-countably-tight-implies-separable.md)
gives separability of $\overline U$, hence of its open subspace $U$.

Choose a maximal disjoint family of nonempty separable open subsets of $X$.
It is countable, and its union is dense by the preceding paragraph. Taking a
countable dense subset of each member and forming their union gives a
countable dense subset of $X$. $\blacksquare$
