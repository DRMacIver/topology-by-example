---
name: Core-compact pseudonormal D-spaces are locally relatively compact
kind: implication
hypotheses: [van-douwen-d-space, pseudonormal, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CoreCompactSpace.locallyRelativelyCompact_of_dSpace
---
## Statement

Every [core-compact](../properties/core-compact.md)
[pseudonormal](../properties/pseudonormal.md) [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point $x$ specialises to a closed point $y$. Indeed, $\overline{\{x\}}$
is a [closed subspace of a D-space](closed-subspace-van-douwen-d-space.md)
and so is itself a D-space. It [has a closed point](nonempty-van-douwen-d-space-implies-has-closed-point.md),
which is closed in the whole space.

By core-compactness and pseudonormality, $y$ has an
[open neighbourhood with compact closure](core-compact-pseudonormal-closed-point-implies-not-nowhere-locally-compact.md).
Since $y\in\overline{\{x\}}$, this neighbourhood also contains $x$. $\blacksquare$
