---
name: Open homeomorphism orbits and compact point closures
kind: implication
hypotheses: [compact-point-closures, open-orbits]
conclusion: r0
status: lean
lean: TopologyByExample.StrongLocalCones.r0_of_compact_closures
---
## Statement

Suppose $X$ has [open homeomorphism orbits](../properties/open-orbits.md)
and [compact point closures](../properties/compact-point-closures.md).
Then $X$ satisfies [$R_0$](../properties/r0.md).

## Proof

Write $a\le b$ if $a\in\overline{\{b\}}$.
Fix $x\in X$. The compact space $\overline{\{x\}}$ has a minimal
nonempty closed subset $F$, since every chain of nonempty closed
subsets has nonempty intersection and Zorn's lemma applies.
As $\overline{\{x\}}$ is closed in $X$, every point of $F$ has closure
$F$ in $X$. Thus for $m\in F$ we have $t\le m\Rightarrow m\le t$.

Since $m\le x$, the open homeomorphism orbit of $m$ contains $x$.
A homeomorphism carrying $m$ to $x$ preserves and reflects the
specialisation preorder. It follows that $y\le x\Rightarrow x\le y$,
as required. $\blacksquare$
