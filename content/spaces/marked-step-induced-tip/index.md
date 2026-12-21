---
name: The step function extension with marked multiplicities
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PaintedStepTip.nonempty}
lean:
  type: TopologyByExample.PaintedStepTip.Space
  module: TopologyByExample.Spaces.PaintedStepTip
forms:
  subject: the step function extension with marked multiplicities
---
## Definition

Let $Y=X\cup\{p\}$ be the
[step function quotient with a cocountable point](../step-induced-tip/index.md).
Choose a countable dense subset $D$ of $X$, possible by
[second countability](../step-induced-labels/second-countable.md).
Choose distinct integers $m(x)\ge3$ for $x\in D$. Put $m(p)=2$
and $m(x)=1$ for $x\in X\setminus D$.

Take the set of pairs $(y,i)$ with $y\in Y$ and $0\le i<m(y)$
an integer. Its open sets are the inverse images of opens of $Y$
under the first projection $q$.

## Description

The multiplicities force every [homeomorphism](compact-open-homeo-group.md)
to preserve each fibre of $q$. The space is
[metacompact](metacompact.md), [aspherical](aspherical.md) and
of [dimension at most one](dim-at-most-one.md).
