---
name: 'Under $\mathsf{MA}(\aleph_1)$, ccc Corson compacta are metrizable'
kind: general
status: lean
axioms: [martins-axiom-aleph-one]
lean: TopologyByExample.CompactHausdorff.maAlephOne_corsonCompact_ccc_metrizable
concerns:
  properties: [corson-compact, countable-chain-condition, metrizable]
references:
  - source: encyclopedia-general-topology
    locator: Corson compacta
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md). Every [Corson compact](../properties/corson-compact.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) is [metrizable](../properties/metrizable.md).

## Proof

Under $\mathsf{MA}(\aleph_1)$, every ccc topological space has calibre $\aleph_1$: every uncountable family of nonempty open subsets contains an uncountable subfamily with the finite intersection property (by applying $\mathsf{MA}(\aleph_1)$ to the poset of nonempty finite intersections of members of the family). Embed $X$ into $\Sigma(\mathbb{R}^\Gamma)$. If uncountably many coordinates $\gamma \in \Gamma$ were active, then some rational threshold $\varepsilon > 0$ would yield uncountably many nonempty open sets $U_\gamma = \{x \in X : |x(\gamma)| > \varepsilon\}$. Applying calibre $\aleph_1$ produces an uncountable subfamily with the finite intersection property; by compactness of $X$, their closures (contained in $\{x \in X : |x(\gamma)| \ge \varepsilon\}$) have a common point $x_0 \in X$, whose support is then uncountable, contradicting $X \subseteq \Sigma(\mathbb{R}^\Gamma)$. Hence only countably many coordinates are active, so $X$ embeds into a second-countable metrizable space. $\blacksquare$
