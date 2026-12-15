---
name: 'Almost discrete T₁ spaces are monotonically normal'
kind: implication
hypotheses: [almost-discrete, t1]
conclusion: monotonically-normal
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.monotonicallyNormal
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) [$T_1$](../properties/t1.md) space is
[monotonically normal](../properties/monotonically-normal.md).

## Proof

For an open set $U$ containing $x$, take $\mu(x,U)=\{x\}$ if $x$
is isolated and $\mu(x,U)=U$ otherwise. If $x\ne y$, at least one
of the two points is isolated. Thus $\mu(x,U)$ and $\mu(y,V)$ can
meet only if $x\in V$ or $y\in U$. For $x=y$ both memberships hold. $\blacksquare$
