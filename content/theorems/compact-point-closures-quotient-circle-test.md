---
name: 'A homotopy equivalence from closed specialisations in the Kolmogorov quotient'
kind: general
concerns:
  properties: [compact-point-closures, countable-closed-point-separation, dim-at-most-one, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.reduction
---
## Statement

Suppose $X$ has [compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
Assume also that $X$ has [dimension at most one](../properties/dim-at-most-one.md)
or a [countable dispersion set](../properties/has-countable-dispersion-set.md).

There is a finer topology on $X$, possibly the same topology, preserving
all convergent sequences and their limits, and a homotopy equivalence
from this space to a space $Y$ satisfying one of the following conditions.
Its fibres are closed in the original topology.

* $Y$ is [weak Hausdorff](../properties/weak-hausdorff.md) of [dimension at most one](../properties/dim-at-most-one.md).
* $Y$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Let $q:X\to Q$ be the Kolmogorov quotient map. Its target inherits
[compact point closures](kolmogorov-quotient-compact-point-closures.md)
and whichever of the [dimension bound](kolmogorov-quotient-dim-at-most-one.md)
and the [dispersion condition](kolmogorov-quotient-has-countable-dispersion-set.md)
holds in $X$. Being $T_0$, it has
[closed specialisations](compact-point-closures-closed-specialisations.md)
at every point. Apply the [graph construction](closed-specialisations-graph.md)
to $Q$. Its space $Y$ of closed points is Hausdorff, inherits the
specified bound or dispersion condition and satisfies the corresponding
conclusion. The map $r:Q\to Y$ taking a point to its unique closed
specialisation has closed fibres and preserves sequences and their limits.

Give $X$ the topology of the graph $Z$ of $r q$ in $X\times Y$.
The first projection to $X$ is continuous and its inverse preserves
convergent sequences and their limits. The second projection to $Y$
has fibres closed in the original topology since they are preimages
under $q$ of fibres of $r$.

Choose a section $j:Q\to X$ of $q$. It is continuous because all open
sets of $X$ are preimages of open sets of $Q$. Thus $y\mapsto(j(y),y)$
is a continuous section of the second projection. Each $x$ is
indistinguishable from $j(q(x))$, which specialises to $j(r(q(x)))$.
Consequently $(x,r(q(x)))$ specialises in $Z$ to $(j(r(q(x))),r(q(x)))$.
This gives a [homotopy to the identity](pointwise-specialisation-homotopy.md)
for the composite on $Z$. $\blacksquare$
