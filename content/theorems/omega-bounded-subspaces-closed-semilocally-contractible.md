---
name: 'Closedness of $\omega$-bounded subspaces under semilocal contractibility and complete normality'
kind: general
concerns:
  properties: [omega-bounded, t2, completely-normal, semilocally-contractible]
status: lean
lean: TopologyByExample.OrdinalContraction.closed_bounded
---
## Statement

In a [semilocally contractible](../properties/semilocally-contractible.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space, every
[$\omega$-bounded](../properties/omega-bounded.md) subspace is closed.

## Proof

Suppose $A$ is such a subspace of $X$ and $x\in\overline A$.
Choose a neighbourhood $U$ of $x$ whose inclusion in $X$ is homotopic
to a constant. By [regularity](../properties/regular.md) choose a
closed neighbourhood $D$ of $x$ inside $U$.

The subspace $A\cap D$ is closed in $A$, so the closure in $A$ of any
countable subset of $A\cap D$ is compact and lies in $A\cap D$.
The inclusion of $A\cap D$ in $X$ contracts by restricting the
homotopy on $U$. The [embedding criterion](nullhomotopic-omega-bounded-subspaces.md)
now makes $A\cap D$ compact, hence closed in $X$. Since $D$ is a
neighbourhood of $x$, we get $x\in\overline{A\cap D}=A\cap D$.
$\blacksquare$
