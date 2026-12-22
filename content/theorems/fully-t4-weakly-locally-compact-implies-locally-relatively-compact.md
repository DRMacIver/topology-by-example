---
name: Fully T₄ weakly locally compact spaces are locally relatively compact
kind: implication
hypotheses: [fully-t4, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.locallyRelativelyCompactSpace_of_fullyT4Space_of_weaklyLocallyCompactSpace
---
## Statement

Every [fully T₄](../properties/fully-t4.md)
[weakly locally compact](../properties/weakly-locally-compact.md) space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

For each $x \in X$, choose a compact neighbourhood $K_x$ of $x$, and let
$\mathcal{U} = \{\operatorname{int}(K_x) : x \in X\}$. Applying the point-star
refinement property twice gives open covers $\mathcal{V}$ and $\mathcal{W}$ of
$X$ such that $\mathcal{V}$ point-star refines $\mathcal{U}$ and $\mathcal{W}$
point-star refines $\mathcal{V}$. Fix $x \in X$, choose $A \in \mathcal{W}$
with $x \in A$, and choose $p \in X$ such that every $C \in \mathcal{V}$
containing $x$ satisfies $C \subseteq \operatorname{int}(K_p)$. For any
$y \in \overline{A}$, pick $B \in \mathcal{W}$ with $y \in B$; then
$B \cap A$ contains some point $z$. Some $C \in \mathcal{V}$ contains the star
of $z$ in $\mathcal{W}$, so $A \cup B \subseteq C$. Since $x \in A \subseteq C$,
we have $y \in B \subseteq C \subseteq K_p$. Hence $\overline{A}$ is a closed
subset of the compact set $K_p$ and is therefore compact. $\blacksquare$
