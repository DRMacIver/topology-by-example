---
name: Weakly Volterra
aliases: [weakly Volterra space]
role: secondary
counted: false
lean: (TopologyByExample.WeaklyVolterraSpace X)
lean_invariant: TopologyByExample.WeaklyVolterraSpace.invariant
forms:
  adjective: weakly Volterra
  predicate: is weakly Volterra
  negation: is not weakly Volterra
  plural: are weakly Volterra
  plural_negation: are not weakly Volterra
---
## Definition

A space is **weakly Volterra** if every two dense $G_\delta$ sets have
nonempty intersection. The two sets may coincide.

## Motivation

An [isolated point](../theorems/isolated-point-implies-weakly-volterra.md)
belongs to every dense set. A different sufficient condition is being of
[second category](../theorems/second-category-implies-weakly-volterra.md).
In a countable $T_1$ space every subset is $G_\delta$, so two
[disjoint dense sets](../theorems/countable-t1-weakly-volterra-imply-irresolvable.md)
preclude the weak Volterra property.

## Conventions

The [empty space](../theorems/weakly-volterra-implies-nonempty.md)
is not weakly Volterra. The implication from
[Volterra](../theorems/volterra-nonempty-implies-weakly-volterra.md)
therefore requires nonemptiness.
