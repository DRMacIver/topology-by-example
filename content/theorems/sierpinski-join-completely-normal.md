---
name: Complete normality of a Sierpiński join passes to both summands, and conversely if the upper summand is hereditarily connected
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.completely-normal
  - arg1.completely-normal
- - ~result.completely-normal
  - arg2.completely-normal
- - ~arg1.hereditarily-connected
  - ~arg2.completely-normal
  - result.completely-normal
status: lean
lean: TopologyByExample.SierpinskiJoin.completelyNormalSpace_left
lean_proof: "⟨fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.completelyNormalSpace_left (Y := Y), fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.completelyNormalSpace_right (X := X), fun h1 h2 ↦ by let _ := h1; let _ := h2; infer_instance⟩"
---
## Statement

If $X \triangleleft Y$ is [completely normal](../properties/completely-normal.md), then both $X$ and $Y$ are completely normal. Conversely, if $X$ is [hereditarily connected](../properties/hereditarily-connected.md) and $Y$ is completely normal, then $X \triangleleft Y$ is completely normal.

## Proof

Complete normality is hereditary, so it passes from $X \triangleleft Y$ to both subspaces $X$ and $Y$.

Conversely, suppose $X$ is hereditarily connected and $Y$ is completely normal, and let $A, B \subseteq X \triangleleft Y$ be separated. If $A$ meets $Y$, then $\overline{A}$ contains all of $X$, so $B$ cannot meet $X$; similarly, if $B$ meets $Y$, $A$ cannot meet $X$. Hence either $A, B \subseteq X$ (where one of them is empty, because the union of two nonempty separated sets is disconnected and $X$ is hereditarily connected), one of $A$ and $B$ is empty, or $A, B \subseteq Y$, in which case disjoint open separating sets in the open subspace $Y$ remain open in $X \triangleleft Y$ and separate $A$ and $B$. $\blacksquare$
