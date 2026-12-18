---
name: Non-scattered compact Hausdorff spaces have cardinality at least continuum
kind: implication
hypotheses: [compact, t2, ~scattered]
conclusion: ~cardinality-less-than-c
status: lean
lean: TopologyByExample.SmallPropertySets.not_card_lt_continuum_of_compact_t2_not_scattered
---
## Statement

No non-[scattered](../properties/scattered.md) [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space has [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md).

## Proof

Because $X$ is not scattered, it contains a nonempty subset $S$ with no isolated points. Inductively construct for each binary string $w \in \{0, 1\}^{<\omega}$ a nonempty open set $U_w \subseteq X$ meeting $S$ such that $\overline{U_{w0}} \cap \overline{U_{w1}} = \emptyset$ and $\overline{U_{wi}} \subseteq U_w$: since $U_w \cap S$ is nonempty and $S$ has no isolated points, $U_w \cap S$ contains two distinct points, which can be separated by disjoint open neighbourhoods whose closures lie inside $U_w$ by regularity of $X$. For every infinite binary sequence $\alpha \in \{0, 1\}^\mathbb{N}$, compactness gives a point $x_\alpha \in \bigcap_{n \in \mathbb{N}} \overline{U_{\alpha \upharpoonright n}}$. Distinct sequences $\alpha \ne \beta$ first disagree at some $n$, forcing $x_\alpha$ and $x_\beta$ into the disjoint sets $\overline{U_{(\alpha \upharpoonright n) 0}}$ and $\overline{U_{(\alpha \upharpoonright n) 1}}$, so $\alpha \mapsto x_\alpha$ injects $2^\mathbb{N}$ into $X$ and $|X| \ge \mathfrak{c}$. $\blacksquare$
