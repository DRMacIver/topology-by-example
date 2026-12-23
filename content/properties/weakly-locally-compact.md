---
name: Weakly locally compact
aliases: [locally compact]
cross_ids:
  steen-seebach: locally-compact
  pi-base: P000023
  mathlib: WeaklyLocallyCompactSpace
lean: WeaklyLocallyCompactSpace X
lean_invariant: TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff
references:
  - {source: steen-seebach-2e, locator: "p. 20", note: "calls this property \"locally compact\""}
forms:
  adjective: weakly locally compact
  predicate: is weakly locally compact
  negation: is not weakly locally compact
  plural: are weakly locally compact
  plural_negation: are not weakly locally compact
---
## Definition

A space $X$ is **weakly locally compact** if every point of $X$ has a compact
neighbourhood: a compact set $K \subseteq X$ that contains an open set
containing the point.

## Motivation

Here every point has at least one compact neighbourhood. For [Hausdorff](t2.md) spaces and for [regular](regular.md) spaces this is equivalent to [local compactness](../theorems/locally-compact-implies-weakly-locally-compact.md), where the compact neighbourhoods must be arbitrarily small. In general it is weaker, and has the advantage that every [compact](../theorems/compact-implies-weakly-locally-compact.md) space satisfies it. For example, the [one-point compactification of the rationals](../spaces/opc-rationals/index.md) is compact but not locally compact. The property implies being a [$k_1$-space](../theorems/weakly-locally-compact-implies-k1-space.md).

## Conventions

- Some authors call this property "locally compact".
- Many authors reserve "locally compact" for the property that every point has
  a neighbourhood base of compact sets, which is
  [locally compact](locally-compact.md) here
  ([locally compact spaces are weakly locally compact](../theorems/locally-compact-implies-weakly-locally-compact.md)),
  and some include the Hausdorff property in the definition.
