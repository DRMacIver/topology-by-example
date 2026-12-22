---
name: Discrete kernels from meta-Lindelöfness and compact closures
kind: implication
hypotheses: [t0, locally-relatively-compact, meta-lindelof]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_meta_local
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) [$T_0$](../properties/t0.md) space
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Each point $x$ has an open neighbourhood with compact closure.
Thus $\overline{\{x\}}$ is compact, being closed in that compact
closure. As a nonempty compact $T_0$ space it has a
[closed point](compact-t0-nonempty-implies-has-closed-point.md).
This point is closed in $X$ too, and $x$ specialises to it.

The open neighbourhoods with compact closure cover $X$ and are
way below $X$, since any open cover of $X$ covers each such closure
with finitely many members.
Take a point-countable open refinement by meta-Lindelöfness.
Its members are still way below $X$, since this condition passes
to smaller open sets. The
[point-countable cover criterion](point-countable-way-below-kernel.md)
now gives the result. $\blacksquare$
