---
name: Regular
aliases: [T₃]
cross_ids:
  steen-seebach: t3
  pi-base: P000011
  mathlib: RegularSpace
lean: RegularSpace X
lean_invariant: TopologyByExample.Homeomorph.regularSpace_iff
definition_note:
  note: >-
    The prose speaks of disjoint open sets containing the point and the closed set; the formal
    definition says that the neighbourhood filters 𝓝ˢ s and 𝓝 a are disjoint. They agree by
    separatedNhds_iff_disjoint (disjoint open sets as disjoint 𝓝ˢ filters) and nhdsSet_singleton
    (𝓝ˢ {a} = 𝓝 a).
  lean: [separatedNhds_iff_disjoint, nhdsSet_singleton]
references:
  - {source: willard, locator: "14.1", note: "regular unbundled, T₃ adds T₁"}
  - {source: steen-seebach-2e, locator: "pp. 11–12", note: "calls this property T₃ and uses \"regular\" for regular T₀ spaces"}
forms:
  adjective: regular
  predicate: is regular
  negation: is not regular
  plural: are regular
  plural_negation: are not regular
---
## Definition

A space $X$ is **regular** if for every point $x$ and every closed set $F$ with
$x \notin F$ there are open sets $U \ni x$ and $V \supseteq F$ with
$U \cap V = \emptyset$.

Equivalently, every neighbourhood $W$ of a point $x$ contains a closed
neighbourhood of $x$. Given $W$, take disjoint open sets $U \ni x$ and
$V \supseteq X \setminus \operatorname{int} W$; then $\overline{U}$ is a closed
neighbourhood of $x$, and $\overline{U} \subseteq X \setminus V \subseteq W$.
Conversely, given a closed set $F$ and $x \notin F$, the open set $X \setminus F$
contains a closed neighbourhood $C$ of $x$; then $U = \operatorname{int} C$ and
$V = X \setminus C$ are disjoint open sets containing $x$ and $F$.

## Motivation

Regularity is the separation axiom that ensures every point has a local base of closed neighbourhoods, allowing one to shrink open neighbourhoods without losing control of their closures. It is weaker than [complete regularity](completely-regular.md) and [normality](normal.md) (in the presence of [T₁](t1.md)), yet strong enough to support fundamental results such as Urysohn's metrization theorem for [second countable](second-countable.md) regular [Hausdorff](t2.md) spaces. Separating regularity from [T₀](t0.md) keeps the axiom purely about closed-neighbourhood bases, so that pseudometrizable and indiscrete spaces are regular.

## Conventions

- Some authors call this property T₃ and use "regular" for regular [T₀](t0.md)
  spaces, which are the same as regular [T₁](t1.md) spaces (since
  [regular spaces are R₀](../theorems/regular-implies-r0.md),
  [R₀ T₀ spaces are T₁](../theorems/r0-t0-implies-t1.md), and
  [T₁ spaces are T₀](../theorems/t1-implies-t0.md)). Others use "regular" for
  this property and T₃ for regular T₁ spaces.
