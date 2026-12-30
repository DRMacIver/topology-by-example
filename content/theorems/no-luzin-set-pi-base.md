---
name: 'Without Luzin sets, an uncountable set of points with nowhere dense singletons in a space of countable π-weight has an uncountable nowhere dense subset'
kind: general
concerns:
  properties: [countable-pi-weight, nodec, countable-extent]
axioms: [~exists-luzin-set]
status: lean
lean: TopologyByExample.NodecObstruction.sparse
---
## Statement

Assume [there is no Luzin set](../axioms/exists-luzin-set.md).
Let $X$ be a space of [countable π-weight](../properties/countable-pi-weight.md)
and $A\subseteq X$ uncountable. Suppose $\{x\}$ is nowhere dense
in $X$ for each $x\in A$. Then $A$ contains an uncountable subset
nowhere dense in $X$.

## Proof

Suppose every nowhere dense subset of $A$ in the ambient topology
is countable. Take a countable π-base $\mathcal B$ for $X$. Delete
from $A$ the boundaries of all $B\in\mathcal B$. Each boundary is
nowhere dense, so the remaining $Y$ is uncountable. Put
$W=\operatorname{int}\overline Y$ and $Z=Y\cap W$.
The discarded $Y\setminus Z$ lies in the boundary of the closed set
$\overline Y$, hence is countable as well.

The nonempty traces $Z\cap B$ form a countable clopen π-base on $Z$.
They are clopen by the deletion of the boundaries. If $Z\cap U$ is
nonempty with $U$ open, find $B\subseteq W\cap U$. Density of $Z$
in $W$ gives $Z\cap B\ne\varnothing$.

Every nowhere dense set in $X$ has nowhere dense trace on $Z$,
since $Z$ is dense in the open set $W$. Indeed each nonempty
relatively open part of $Z$ is the trace of a nonempty open subset
of $W$. Shrink the latter to miss the ambient closure of the nowhere
dense set and use density again. In particular the singletons in
$Z$ are nowhere dense there. Now the
[clopen π-base theorem](no-luzin-set-clopen-pi-base.md) gives an
uncountable nowhere dense subset of $Z$. It is nowhere dense in
$X$ as well, since any nonempty open subset of its ambient closure
would meet $Z$ and give nonempty relative interior in its closure
in $Z$. This contradicts our assumption. $\blacksquare$
