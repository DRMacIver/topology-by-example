---
name: Locally compact well-filtered T₀ spaces are sober
kind: implication
hypotheses: [t0, well-filtered, locally-compact]
conclusion: sober
status: lean
lean: TopologyByExample.soberSpace_of_wellFiltered_of_locallyCompact
---
## Statement

Every [T₀](../properties/t0.md) [well-filtered](../properties/well-filtered.md) [locally compact](../properties/locally-compact.md) space is [sober](../properties/sober.md).

## Proof

Let $X$ be T₀, well-filtered, and locally compact, and let $F \subseteq X$ be a nonempty irreducible closed subset. Let $\mathcal{K}$ be the collection of compact saturated subsets $K \subseteq X$ whose interior meets $F$. Picking $p \in F$ and saturating a compact neighbourhood of $p$ shows that $\mathcal{K}$ is nonempty. Given $K_1, K_2 \in \mathcal{K}$, irreducibility of $F$ gives a point $p \in \operatorname{int}(K_1) \cap \operatorname{int}(K_2) \cap F$; saturating a compact neighbourhood of $p$ inside $\operatorname{int}(K_1) \cap \operatorname{int}(K_2)$ yields a lower bound $K_3 \in \mathcal{K}$ with $K_3 \subseteq K_1 \cap K_2$, so $\mathcal{K}$ is filtered. Since every $K \in \mathcal{K}$ meets $F$, well-filteredness applied to the open set $X \setminus F$ yields $x \in F \cap \bigcap \mathcal{K}$. For every $y \in F$ and open neighbourhood $U \ni y$, saturating a compact neighbourhood of $y$ inside $U$ produces $K \in \mathcal{K}$ with $K \subseteq U$, so $x \in U$. Hence $y \in \overline{\{x\}}$ for all $y \in F$, giving $F = \overline{\{x\}}$. $\blacksquare$
