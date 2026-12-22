---
name: Paracompact weakly locally compact spaces are locally relatively compact
kind: implication
hypotheses: [paracompact, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.locallyRelativelyCompactSpace_of_paracompactSpace_of_weaklyLocallyCompactSpace
---
## Statement

Every [paracompact](../properties/paracompact.md)
[weakly locally compact](../properties/weakly-locally-compact.md) space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

For each $x \in X$, choose a compact neighbourhood $K_x$ of $x$. The interiors
$\{\operatorname{int}(K_x) : x \in X\}$ form an open cover of $X$. By
paracompactness, this cover has a locally finite open refinement
$\{V_i : i \in I\}$, where each $V_i \subseteq \operatorname{int}(K_{a(i)})$
for some $a(i) \in X$. Fix $x \in X$. Because $K_x$ is compact and $\{V_i\}$ is
locally finite, the set $F = \{i \in I : V_i \cap K_x \ne \emptyset\}$ is
finite. For any $y \in \overline{K_x}$, choose $i \in I$ with $y \in V_i$; then
$V_i$ meets $K_x$, so $i \in F$ and $y \in V_i \subseteq K_{a(i)}$. Hence
$\overline{K_x}$ is a closed subset of the compact finite union
$\bigcup_{i \in F} K_{a(i)}$, so $\overline{K_x}$ is a closed compact
neighbourhood of $x$. $\blacksquare$
