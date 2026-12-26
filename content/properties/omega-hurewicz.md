---
name: Hurewicz in all finite powers
aliases: [Hurewicz finite powers, ω-Hurewicz]
role: secondary
counted: false
lean: (TopologyByExample.SelectionPrinciples.OmegaHurewicz X)
lean_invariant: TopologyByExample.SelectionPrinciples.OmegaHurewicz.invariant
forms:
  adjective: Hurewicz in all finite powers
  predicate: is Hurewicz in all finite powers
  negation: is not Hurewicz in all finite powers
  plural: are Hurewicz in all finite powers
  plural_negation: are not Hurewicz in all finite powers
---
## Definition

A space $X$ is **Hurewicz in all finite powers** if $X^n$ has the
[Hurewicz property](hurewicz.md) for every $n\in\mathbb N$.

## Motivation

A tuple records a finite set of points. Making choices that cover the whole tuple at once
connects finite powers with selection from $\omega$-covers. The precise criterion is the
conjunction of [ω-Menger selection](../theorems/omega-hurewicz-implies-omega-menger.md)
and [groupable ω-subcovers](../theorems/hurewicz-powers-groupable.md).
The former supplies the [ω-Lindelöf property](../theorems/omega-menger-implies-omega-lindelof.md)
used in the groupability criterion.
[Together they suffice](../theorems/groupable-omega-menger-implies-omega-hurewicz.md)
because a finite box inside a union of open sets can be enlarged a little in each coordinate.
The [Gerlits–Nagy γ property](../theorems/gamma-space-implies-omega-hurewicz.md)
ensures the Hurewicz property in every finite power.
