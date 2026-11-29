---
name: Weakly locally compact
aliases: [locally compact]
cross_ids:
  steen-seebach: locally-compact
  pi-base: P000023
  mathlib: WeaklyLocallyCompactSpace
lean: WeaklyLocallyCompactSpace X
references:
  - {source: steen-seebach-2e, locator: "p. 20", note: "calls this property \"locally compact\""}
---
## Definition

A space $X$ is **weakly locally compact** if every point of $X$ has a compact
neighbourhood: a compact set $K \subseteq X$ containing an open set that
contains the point.

## Conventions

- Some authors call this property "locally compact".
- Many authors reserve "locally compact" for the stronger property that every
  point has a neighbourhood base of compact sets, and some include the
  Hausdorff property in the definition.
