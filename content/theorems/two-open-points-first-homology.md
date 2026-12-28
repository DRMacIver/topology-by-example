---
name: Infinitely generated first homology after adjoining two isolated points
kind: general
concerns:
  properties: [t1, finitely-generated-homology, finitely-generated-fundamental-group]
  operators: [two-open-points]
  spaces: [pseudocircle]
status: lean
lean: TopologyByExample.TwoOpenPoints.not_fg_first
---
## Statement

Let $X$ be an infinite [$T_1$](../properties/t1.md) space of cardinality
less than the [compact partition number](compact-partition-number.md).
Then $H_1(E_2(X);\mathbb Z)$ is not finitely generated, where
$E_2(X)$ is the [extension by two isolated points](../operators/two-open-points.md).

## Proof

Fix $x\in X$ and a [generator](../spaces/pseudocircle/results/first-homology.md)
of the first homology of the pseudocircle. For each $y\in X$ let
$v_y$ be its image under the map sending the lower vertices to $x,y$
and the upper vertices to the two added points.

If the first homology group were finitely generated, so would be
the subgroup spanned by the $v_y$. Thus some finite set $F\subseteq X$
would suffice to generate this subgroup, since each generator uses
only finitely many $v_y$.

Give another copy $Y$ of the set $X$ the cofinite topology. Send
every point in $F$ to $x$ and keep all other values, including both
added points. This defines a continuous map $E_2(X)\to E_2(Y)$.
Indeed the map on old points has finite, hence closed, fibres, and
every open set meeting $Y$ contains both added points.

Each $v_y$ with $y\in F$ now maps to zero. The corresponding map
from the pseudocircle contracts to $x$ by
[specialisation](specialization-relative-homotopy.md).
But for $z\notin F\cup\{x\}$ the class $v_z$ has
[nonzero image](two-open-points-homology-injection.md), a contradiction. $\blacksquare$
