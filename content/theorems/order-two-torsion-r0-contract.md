---
name: Semilocal contractibility and torsion in R₀ spaces of dimension at most one
kind: implication
hypotheses: [dim-at-most-one, r0, semilocally-contractible]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.TailDimension.r0_contract
---
## Statement

If an [R₀](../properties/r0.md) space $X$ of
[dimension at most one](../properties/dim-at-most-one.md) is
[semilocally contractible](../properties/semilocally-contractible.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each point has an open neighbourhood $U$ whose inclusion in $X$ is
nullhomotopic. This homotopy contracts any loop in $U$ through loops
in $X$. Transport along the path traced by its basepoint conjugates
the loop class to the identity, so the original class is trivial.
Applying this to the loop formed by following one path and reversing
another with the same endpoints gives the hypothesis of the
[local path criterion](order-two-torsion-r0.md). $\blacksquare$
