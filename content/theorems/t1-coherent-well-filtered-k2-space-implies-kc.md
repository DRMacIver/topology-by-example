---
name: Compact subsets of compactly generated coherent well-filtered T₁ spaces are closed
kind: implication
hypotheses: [t1, coherent, well-filtered, k2-space]
conclusion: kc-space
status: lean
lean: TopologyByExample.kcSpace_of_t1_coherent_wellFiltered_compactlyGenerated
---
## Statement

Every [compactly generated](../properties/k2-space.md)
[coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md) [$T_1$](../properties/t1.md)
space is [KC](../properties/kc-space.md).

## Proof

Let $C$ be a compact subset of $X$. It suffices to show that $f^{-1}(C)$
is closed for each continuous map $f:K\to X$ from a compact Hausdorff space.
Fix $t$ in the closure of $f^{-1}(C)$. As $N$ runs through the closed
neighbourhoods of $t$, the sets $C\cap f(N)$ are nonempty and form a
filtered family. Every set is saturated by $T_1$, so these intersections
are compact by coherence.

Well-filteredness applied with the empty open set gives a common point
$z$. If $f(t)\ne z$, regularity of $K$ gives a closed neighbourhood
of $t$ contained in $f^{-1}(X\setminus\{z\})$, contradicting the choice
of $z$. Thus $f(t)=z\in C$, as required. $\blacksquare$
