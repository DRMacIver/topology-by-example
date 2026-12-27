---
name: 'Countable dependence of continuous maps on products'
kind: general
status: lean
lean: TopologyByExample.WideDiscrete.depends
concerns:
  properties: [separable, second-countable, t2]
---
## Statement

Every continuous map from a product of
[separable](../properties/separable.md) spaces to a second-countable
Hausdorff space depends on countably many coordinates. That is,
there is a countable set $J$ of coordinates such that agreeing on
$J$ forces equality of the images.

## Proof

The product [satisfies the countable chain condition](products-separable-spaces-countable-chain-condition.md).
For each open set $U$ there is a countable family of basic cylinders in
$U$ with union dense in $U$. Indeed, choose a maximal pairwise
disjoint family of nonempty such cylinders. Its union must meet
every nonempty open subset of $U$.

The closure of $U$ is determined by the coordinates used by these
cylinders. Replacing the other coordinates by fixed values gives
a continuous map preserving every selected cylinder, hence
preserving the closure of their union.

Apply this observation to inverse images of a countable base of
the range space, taking the union of the resulting coordinate sets.
If two images differed they would have disjoint open neighbourhoods.
One could take the first neighbourhood basic, in which case the
second point would lie outside the closure of its inverse image. $\blacksquare$
