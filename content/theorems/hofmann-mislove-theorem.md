---
name: Hofmann–Mislove theorem
kind: general
status: lean
lean: TopologyByExample.hofmannMisloveEquiv_subset_iff
concerns:
  properties: [sober, compact, well-filtered]
---
## Statement

Let $X$ be a [sober](../properties/sober.md) space. The assignment $K \mapsto \{U \subseteq X : U \text{ open},\; K \subseteq U\}$ is an order-reversing bijection between the compact saturated subsets of $X$ (ordered by inclusion) and the Scott-open filters of open subsets of $X$ (ordered by inclusion), with inverse $\mathcal{F} \mapsto \bigcap \mathcal{F}$.

## Proof

For any compact saturated subset $K \subseteq X$, the family $\mathcal{U}(K) = \{U \text{ open} : K \subseteq U\}$ is nonempty (it contains $X$), upward-closed, closed under finite intersections, and Scott-open by compactness of $K$; because $K$ is saturated, $\bigcap \mathcal{U}(K) = K$. Conversely, for any Scott-open filter $\mathcal{F}$ of open subsets of $X$, sobriety implies that $K = \bigcap \mathcal{F}$ is compact and saturated and that every open set $U \supseteq K$ belongs to $\mathcal{F}$ (if $U \notin \mathcal{F}$, Zorn's lemma gives a maximal open set $M \supseteq U$ outside $\mathcal{F}$, whose complement is irreducible closed and therefore $\overline{\{x\}}$ for a point $x \in \bigcap \mathcal{F} \setminus U$, a contradiction). Hence $\mathcal{U}(\bigcap \mathcal{F}) = \mathcal{F}$, and $K_1 \subseteq K_2$ holds if and only if $\mathcal{U}(K_2) \subseteq \mathcal{U}(K_1)$. $\blacksquare$
