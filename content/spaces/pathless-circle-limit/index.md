---
name: Pathless circle limit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Pathless.continuum.carrier
  module: TopologyByExample.Spaces.PathlessConstruction
forms:
  subject: the pathless circle limit
---
## Definition

Start with a [circle](../circle/index.md). Given a space $X$ at a finite
stage, we construct the next stage over $Y=X\times S^1$. Each stage
is a nondegenerate, compact, connected, locally connected, first countable,
separable Hausdorff space.

### Choosing the points

Consider every path $\gamma$ in $Y$ whose projection to $X$ is nonconstant.
Choose a point $\gamma(t)=(a,b)$ on each such path, with distinct first
coordinates for distinct paths. Require also that some sequence
$t_n\to t$ gives $\gamma(t_n)=(x_n,b_n)$ with the $x_n$ distinct and
different from $a$.

Indeed $Y$ has cardinality at most $\mathfrak c$, since each point is the
limit of a sequence in a countable dense set. A path is determined on
a countable dense set of times. Thus there are at most $\mathfrak c$
paths. Each nonconstant projected path takes $\mathfrak c$ values, by
separating two values with a continuous real function. Discard the
values at a fixed countable dense set of times. At any remaining value
one can approach a time giving that value by dense-set times and pass
to a subsequence with distinct projected values. Well-order the paths
in order type at most the initial ordinal of the continuum. At each
step fewer than $\mathfrak c$ values have already been used.

### Resolving a point

Write $P(u)=\max(-1,\min(1,u))$. Choose a continuous real function
$A$ on the circle which agrees near $b$ with a local coordinate centred
at $b$. Choose a continuous $d\geq 0$ on the circle vanishing on a
closed neighbourhood of $b$ inside that chart and positive outside it.
Take a continuous $r\geq 0$ on $X$ vanishing exactly at $a$, possible
since the point is a closed $G_\delta$ in a normal space.
Put $R(x,y)=r(x)+d(y)$. By the Tietze extension theorem choose a continuous
$h:X\to\mathbb R$ satisfying
$$
h(a)=0,\qquad h(x_n)=A(b_n)-(-1)^n R(x_n,b_n).
$$
These prescribed values converge to zero.

Introduce a coordinate $z\in[-1,1]$ for this path and impose the equation
$$
z=P\bigl(z+A(y)-h(x)-R(x,y)z\bigr).
$$
At $(a,b)$ the whole interval is allowed. Elsewhere there is just one
value. When $R>0$ it is $P((A(y)-h(x))/R(x,y))$, and when $R=0$
away from $(a,b)$ it is the sign of $A(y)$.

### Taking the limit

Use all the equations simultaneously, one coordinate per path,
with the subspace topology in the product of $Y$ and the intervals.
Project to $X$ for the bonding map. The **pathless circle limit**
is the inverse limit of the resulting sequence.
The [local charts](locally-connected.md) and [density argument](separable.md)
ensure the construction can be repeated.

## Description

This [locally connected](locally-connected.md) continuum is
[first countable](first-countable.md) and [separable](separable.md),
but [all paths are constant](totally-path-disconnected.md).
Its [third power](../pathless-circle-limit-cube/index.md) fails complete normality.
