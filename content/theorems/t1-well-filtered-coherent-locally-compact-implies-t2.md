---
name: Locally compact coherent well-filtered T₁ spaces are Hausdorff
kind: implication
hypotheses: [t1, well-filtered, coherent, locally-compact]
conclusion: t2
status: lean
lean: TopologyByExample.t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact
---
## Statement

Every [T₁](../properties/t1.md) [well-filtered](../properties/well-filtered.md) [coherent](../properties/coherent.md) [locally compact](../properties/locally-compact.md) space is [Hausdorff](../properties/t2.md).

## Proof

Let $X$ be T₁, well-filtered, coherent, and locally compact, and let $x \ne y$ in $X$. Because $X$ is T₁, every subset of $X$ is saturated. Let $\mathcal{K}_x$ and $\mathcal{K}_y$ be the collections of compact neighbourhoods of $x$ and $y$, respectively, and set $\mathcal{K} = \{K_x \cap K_y : K_x \in \mathcal{K}_x,\; K_y \in \mathcal{K}_y\}$. Local compactness makes $\mathcal{K}$ nonempty, and coherence makes every member of $\mathcal{K}$ compact and $\mathcal{K}$ filtered. For any $z \ne x$, local compactness gives a compact neighbourhood of $x$ inside $X \setminus \{z\}$, so $\bigcap \mathcal{K}_x = \{x\}$ and similarly $\bigcap \mathcal{K}_y = \{y\}$; hence $\bigcap \mathcal{K} = \emptyset$. By well-filteredness applied to $\emptyset$, some $K_x \in \mathcal{K}_x$ and $K_y \in \mathcal{K}_y$ are disjoint, and their interiors are disjoint open neighbourhoods of $x$ and $y$. $\blacksquare$
