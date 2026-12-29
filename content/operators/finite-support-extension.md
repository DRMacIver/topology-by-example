---
name: Finite support extension
arity: 1
lean: TopologyByExample.FiniteSupportExtension {arg1}
notation: 'F({arg1})'
phrase: the finite support extension of {arg1}
---
## Definition

Form the **finite support extension** $F(X)$ by adjoining a vertex
$v_A$ for each finite subset $A\subseteq X$, including the empty set.
Give an original point $x$ support $\{x\}$ and give $v_A$ support $A$.

A set $U$ is open when $U\cap X$ is open in $X$ and whenever $v_A\in U$,
every point with support contained in $A$ belongs to $U$. Both conditions
are preserved by arbitrary unions and finite intersections, and hold
for the empty set and the whole space.

## Notes

The copy of $X$ is [open](../theorems/finite-support-extension-open-embedding.md).
Any two points have a common specialisation, making $F(X)$
[ultraconnected](../theorems/finite-support-extension-ultraconnected.md).
Although vertices occur for all finite supports, a compact subset
[meets only finitely many vertices](../theorems/finite-support-extension-compact-subsets.md).
This allows the inclusion of $X$ to
[retain its homology classes](../theorems/finite-support-extension-homology.md)
when $X$ is a nonempty path connected normal Hausdorff $LC$ space.
The extension preserves and reflects
[core-compactness](../theorems/finite-support-extension-core-compact.md),
[countable type](../theorems/finite-support-extension-countable-type.md) and
[σ-discreteness](../theorems/finite-support-extension-sigma-discrete.md).
