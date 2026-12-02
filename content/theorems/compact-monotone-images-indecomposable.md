---
name: Compact monotone images of indecomposable spaces
kind: general
status: lean
lean: TopologyByExample.IndecomposableSpace.of_surjective_monotone
---
## Statement

A map is *monotone* if each of its fibres is connected, with the empty set
counted as connected. Let $X$ be compact, let $Y$ be Hausdorff, and let
$f:X\to Y$ be a continuous monotone surjection. If $X$ cannot be covered
by two proper compact connected subsets, neither can $Y$.

## Proof

Suppose $Y=A\cup B$, where $A$ and $B$ are compact and connected.
Their preimages are closed in the compact space $X$, hence compact.
They are [connected](closed-monotone-map-connected-preimages.md), since
$f$ is a closed map with connected fibres. They cover $X$, so one of
them is $X$. Surjectivity then gives $A=Y$ or $B=Y$.
$\blacksquare$
