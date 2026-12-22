---
name: Completely normal hyperconnected spaces are locally compact
kind: implication
hypotheses: [completely-normal, hyperconnected]
conclusion: locally-compact
status: lean
lean: TopologyByExample.locallyCompactSpace_of_completelyNormal_preirreducible
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[hyperconnected](../properties/hyperconnected.md) space is
[locally compact](../properties/locally-compact.md).

## Proof

Let $x \in X$ and let $W$ be an open neighbourhood of $x$. If no open
neighbourhood $U \subseteq W$ of $x$ is strictly contained in $W$, then every
open set meeting $W$ at $x$ contains $W$, so $W$ is compact and gives the
required compact neighbourhood inside $W$. Otherwise, choose an open
neighbourhood $U$ of $x$ with $U \subsetneq W$ and pick $m \in W \setminus U$.
We show that $K = U \cup \{m\}$ is compact. Let $\mathcal{V}$ be an open cover
of $K$ and pick $V_0 \in \mathcal{V}$ with $m \in V_0$. For any $y \in U$, if
$y \notin V_0$ then $U$ separates $y$ from $\overline{\{m\}}$ (since
$m \notin U$) and $V_0$ separates $m$ from $\overline{\{y\}}$ (since
$y \notin V_0$), so $\{m\}$ and $\{y\}$ are separated sets. By complete
normality they have disjoint open neighbourhoods, contradicting
hyperconnectedness. Hence $K \subseteq V_0$, so $K$ is compact with
$x \in U \subseteq K \subseteq W$. $\blacksquare$
