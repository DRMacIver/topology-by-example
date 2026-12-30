---
name: 'A bound by regular open sets for normal subspaces'
kind: general
concerns:
  properties: [normal, countably-many-regular-open-sets, closed-discrete-continuum]
status: lean
lean: TopologyByExample.MeasureInterval.jones
---
## Statement

Let $Y$ be a [normal](../properties/normal.md) subspace of $X$.
Let $D$ be closed and discrete in $Y$, with
$D\subseteq\operatorname{int}_X\overline Y^{\,X}$. Every subset of
$D$ is the intersection of $D$ with a
[regular open set](../properties/countably-many-regular-open-sets.md)
of $X$. In particular, writing the regular open count with the
usual infinite lower bound,
$$
2^{|D|}\leq\max\{\aleph_0,|\operatorname{RO}(X)|\}.
$$
The inclusion hypothesis holds whenever $Y$ is dense in $X$,
including $Y=X$.

## Proof

For $A\subseteq D$, both $A$ and $D\setminus A$ are closed in $Y$.
Separate them by disjoint open sets in $Y$, and lift those sets to
open sets $G,H$ of $X$ respectively. Write
$W=G\cap\operatorname{int}_X\overline Y^{\,X}$. The open set
$W\cap H$ misses $Y$ and lies in its closure, so is empty.
Thus $A\subseteq W$ and $\overline W$ misses $H$, which contains
$D\setminus A$. The regular open set $\operatorname{int}\overline W$
has trace $A$ on $D$. This gives a surjection from
$\operatorname{RO}(X)$ onto the power set of $D$. $\blacksquare$
