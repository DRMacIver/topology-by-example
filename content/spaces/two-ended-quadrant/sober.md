---
value: true
status: lean
lean: TopologyByExample.TwoEndedQuadrant.soberSpace
---
Every point of $Q$ is closed (since $Q$ is [locally Hausdorff](locally-hausdorff.md), hence T₁), so
$Q$ is T₀ and $\overline{\{x\}} = \{x\}$ for every $x \in Q$. Let $S \subseteq Q$ be a closed
irreducible set, and pick $x \in S$. We show that $S = \{x\}$, so $x$ is the generic point of $S$.

Suppose $y \in S$ with $y \ne x$. If either $x$ or $y$ lies in $A$, then $x$ and $y$ have disjoint
open neighbourhoods $U$ and $V$ in $Q$, contradicting irreducibility of $S$. Otherwise
$\{x, y\} = \{c, r\}$. Then $U_0$ and $V_0$ are open neighbourhoods of $c$ and $r$, so by
irreducibility there exists $z \in S \cap U_0 \cap V_0$. Since $U_0 \cap V_0 \subseteq A$, we have
$z \in A$, and now $z$ and $c$ are two distinct points of $S$ with disjoint open neighbourhoods,
again contradicting irreducibility. Thus $S = \{x\}$, and $Q$ is
[sober](../../properties/sober.md). $\blacksquare$
