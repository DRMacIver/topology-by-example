---
name: Compact monotone images of indecomposable spaces
kind: general
status: lean
lean: TopologyByExample.IndecomposableSpace.of_surjective_monotone
---
## Statement

A map is *monotone* if each of its fibres is connected, with the empty set counted as connected. Let $X$ be compact, let $Y$ be Hausdorff, and let $f : X \to Y$ be a continuous monotone surjection. If $X$ cannot be covered by two proper compact connected subsets, then neither can $Y$.

## Proof

Suppose $Y = A \cup B$, where $A$ and $B$ are compact connected subsets of $Y$. Because $Y$ is Hausdorff, $A$ and $B$ are closed in $Y$, so their preimages $f^{-1}(A)$ and $f^{-1}(B)$ are closed in the compact space $X$ and therefore compact. Since $X$ is compact and $Y$ is Hausdorff, $f$ is a closed map; being also monotone and surjective, it has [connected preimages of connected sets](closed-monotone-map-connected-preimages.md), so $f^{-1}(A)$ and $f^{-1}(B)$ are connected. Because $f^{-1}(A) \cup f^{-1}(B) = X$, the hypothesis on $X$ gives $f^{-1}(A) = X$ or $f^{-1}(B) = X$. Surjectivity of $f$ then yields $A = Y$ or $B = Y$. $\blacksquare$
