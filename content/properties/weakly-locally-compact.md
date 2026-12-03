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

## Conventions

- Some authors call this property "locally compact".
- Many authors reserve "locally compact" for the property that every point has
  a neighbourhood base of compact sets, which is
  [locally compact](locally-compact.md) here
  ([locally compact spaces are weakly locally compact](../theorems/locally-compact-implies-weakly-locally-compact.md)),
  and some include the Hausdorff property in the definition.
