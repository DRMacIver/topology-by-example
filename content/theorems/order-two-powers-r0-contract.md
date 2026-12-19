---
name: Torsion-free fundamental groups in R₀ spaces of dimension at most one under semilocal contractibility
kind: implication
hypotheses: [dim-at-most-one, semilocally-contractible, r0]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.torsionFree_fundamental
lean_proof: "@TopologyByExample.LiftedGroups.torsionFree_fundamental X t (@TopologyByExample.LiftedGroups.of_r0 X t h1 h3 (@TopologyByExample.LiftedGroups.contract X t h2))"
---
## Statement

Let $X$ be an [$R_0$](../properties/r0.md) space
of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each point has an open neighbourhood whose inclusion into $X$ is
nullhomotopic. Thus any loop there contracts freely in $X$, so its
class is also trivial at its basepoint.
Hence two paths in this open neighbourhood with the same endpoints
are homotopic relative to their endpoints in $X$.

The fundamental groups therefore admit
[partial lifts through a free group](order-two-partial-lifts-r0.md).
If $g^n=1$ with $n>0$, lift the multiplication table on
$\{1,g,\ldots,g^n\}$. The lift of $1$ is idempotent and hence is the
identity, and the lift of $g$ has $n$th power equal to that identity.
Free groups are torsion-free, so the lift of $g$ is trivial. Projecting
gives $g=1$. $\blacksquare$
