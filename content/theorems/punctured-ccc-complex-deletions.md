---
name: A continuous map on a punctured ccc complex ignores deletions outside a countable set of coordinates
kind: general
concerns: {properties: [countable-chain-condition, corson-compact, projectively-sigma-compact]}
status: lean
lean: TopologyByExample.Independence.Punctured.control
---
## Statement

Let $X=X(\mathcal C)$ be the [punctured space of a ccc complex](punctured-ccc-complex-extent.md).
Given a continuous map $f$ from $X$ into a [second countable](../properties/second-countable.md)
[Hausdorff](../properties/t2.md) space,
some countable set of coordinates $S$ has the following property.
Deleting any coordinates outside $S$ from a support without making it
empty leaves $f$ unchanged.

## Proof

For each member of a countable base in the target, take a maximal disjoint
family of nonempty finite cylinders contained in its inverse image $U$.
These families are countable, since $X$ is open in $K(\mathcal C)$ and so
satisfies the countable chain condition. Let $S$ be the union of the finite
sets of coordinates used to define their cylinders.

Take $x\in U$ and $y$ obtained by the allowed deletions. To see that
$y\in\overline U$, fix a cylinder neighbourhood of $y$ on a finite
set $J$ which includes a coordinate present in $y$. By maximality,
some chosen cylinder in $U$ contains a point $z$ agreeing with $x$ on
$J$. Change $z$ on $J$ to agree with $y$. This only deletes coordinates,
leaves a nonempty support and preserves all coordinates in $S$, so the
new point is still in the chosen cylinder. It is also in the prescribed
neighbourhood of $y$.

Thus $f(y)$ lies in the closure of every basic neighbourhood of $f(x)$,
giving equality by Hausdorffness. $\blacksquare$
