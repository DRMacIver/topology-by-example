---
name: "Locally compact Hausdorff spaces with $G_\\delta$ points are first countable"
kind: implication
hypotheses: [weakly-locally-compact, t2, gdelta-points]
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints
cross_ids:
  pi-base: [T000503]
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md) [Hausdorff](../properties/t2.md) space with [$G_\delta$ points](../properties/gdelta-points.md) is [first countable](../properties/first-countable.md).

## Proof

Write $\{x\} = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n$ open. Choose a compact neighbourhood $K$ of $x$. Local compactness and the Hausdorff axiom give regularity. By regularity choose open neighbourhoods $V_n$ of $x$ with $\overline{V_n} \subseteq U_n$.

For each open neighbourhood $W$ of $x$, the closed subsets $K \setminus W$ and $K \cap \overline{V_n}$ of $K$ have empty intersection. Countable compactness of $K$ gives a finite subfamily with empty intersection. Thus $K \cap \bigcap_{i \le n} V_i \subseteq W$ for some $n$, and these countably many neighbourhoods form a local base at $x$. $\blacksquare$
