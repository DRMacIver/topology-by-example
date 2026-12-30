---
name: A finite row complement topology is of countable type exactly when at most countably many rows are infinite
kind: general
concerns:
  properties: [countable-type, pointwise-countable-type, has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.FiniteRows.Rows.countable_types
---
## Statement

In the [topology of finite row complements](finite-row-complements.md),
the following are equivalent.

* $X$ is [of countable type](../properties/countable-type.md).
* $X$ is of [pointwise countable type](../properties/pointwise-countable-type.md).
* At most countably many rows are infinite.

For nonempty $X$ these are also equivalent to the existence of
[a nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md).

## Proof

Apply the definition of countable type to singletons to get pointwise
countable type. If $X$ has a point, this gives a nonempty compact set
$K$ of countable character. It [meets each row in a finite set](finite-row-complements.md),
so its complement meets every infinite row. The
[outer character criterion](finite-row-outer.md) makes the set of
such rows countable.

Conversely, enlarge any compact set by adjoining all finite rows.
The result still meets each row in a finite set, so is compact.
Its complement meets only the countably many infinite rows, giving
countable character when the enlargement is nonempty. The empty set
is its own neighbourhood base member. $\blacksquare$
