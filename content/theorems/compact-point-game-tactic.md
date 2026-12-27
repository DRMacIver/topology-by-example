---
name: 'Single-move tactics and metacompactness'
kind: general
concerns: {properties: [weakly-locally-compact, t2, metacompact]}
status: lean
lean: TopologyByExample.CompactPoint.tactical_iff
references:
  - source: qagt-v34n1-p1-clontz
    locator: 'Theorem 1.5, p. 2'
    note: 'Gruenhage''s characterization. The proof here uses countable batches of centres.'
---
## Statement

Suppose $X$ is [Hausdorff](../properties/t2.md) and every point
has a [compact neighbourhood](../properties/weakly-locally-compact.md).
K has a winning $1$-tactic in the
[compact-point game](compact-point-game-blocks.md) if and only
if $X$ is [metacompact](../properties/metacompact.md).

## Proof

*From a tactic to metacompactness.* Use the
[compact-valued map](compact-point-game-rules.md) $R$ for the
tactic. At each $x$ choose an open neighbourhood $V_x$ such that
$x\in R(y)$ for every $y\in V_x$. Indeed, if this fails, fix a
compact neighbourhood of $x$. In its interior choose successive
points $y$ outside all earlier values of $R$ with $x\notin R(y)$.
This is always possible since the earlier values form a finite
family of closed sets missing $x$. The resulting sequence lies
in a compact set and cannot be locally finite.

Given an open cover, shrink $V_x$ to lie both in a cover member
and in a compact neighbourhood $C_x$. Use the
[batch construction](compact-point-game-batches.md) with the same
map $y\mapsto R(y)\cup C_y$ at every index. This map satisfies the
[escape condition](compact-point-game-late.md) since sequences
avoiding earlier values of $R$ are locally finite.

Apply the [thinning lemma](compact-point-game-shrinking.md)
within each batch, taking $O$ to be the region covered by the
original sets of earlier batches. Its hypotheses hold because
$C_x$ is covered by the end of the batch containing $x$. Every
point remains covered at the first batch that covered it. At a
point $y$, each remaining set containing $y$ has centre in $R(y)$.
This compact set [meets only finitely many batches](compact-point-game-compact-finite.md).
Within each batch the new family is point-finite, so the entire
refinement is point-finite.

*From metacompactness to a tactic.* Refine the cover by interiors of
compact neighbourhoods to a point-finite open cover. Choose a
compact set containing each member. For $R(y)$ take the union of
the finitely many compact sets chosen for members containing $y$.
A sequence avoiding the earlier values of $R$ can visit any
member of the refinement at most once. Thus $R$ gives a
[winning tactic](compact-point-game-rules.md). $\blacksquare$
