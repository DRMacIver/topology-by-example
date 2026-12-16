---
name: Cocountable bouquet of four-point circles
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CocountableBouquet.Space
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle09
forms:
  subject: the cocountable bouquet of four-point circles
---
## Definition

Take a common point $o$ and, for each $i\in\mathbb R$, three further
points $b_i,x_i,y_i$. Write $C_i=\{o,b_i,x_i,y_i\}$. A set $U$ is open
if it satisfies the following two conditions.

* Whenever $U$ contains $x_i$ or $y_i$ it contains both $o$ and $b_i$.
* Whenever $o\in U$, the set of indices $i$ for which $C_i$ is not
  contained in $U$ is countable.

These conditions allow the empty set and the whole space. They are
preserved by unions and finite intersections. Each branch $C_i$ is a
[four-point circle](../pseudocircle/index.md) with $o,b_i$ above
$x_i,y_i$. Indeed, a relatively open set on one circle that contains
$o$ extends to an open set by adjoining every other circle. A relatively
open set omitting $o$ is already open in the bouquet.

## Description

This [path-connected](path-connected.md)
[P-space](p-space.md) has
[no injective convergent sequence](has-nontrivial-convergent-sequence.md).
Every neighbourhood of the common point contains a whole branch
with [a loop that cannot be contracted](semilocally-simply-connected.md).
The branches yield [infinitely many characters of the fundamental
group](results/characters.md).
