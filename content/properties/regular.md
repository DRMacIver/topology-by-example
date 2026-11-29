---
name: Regular
aliases: [T₃]
role: secondary
cross_ids:
  steen-seebach: t3
  pi-base: P000011
  mathlib: RegularSpace
lean: RegularSpace X
references:
  - {source: willard, locator: "14.1", note: "regular unbundled, T₃ adds T₁"}
---
## Definition

A space $X$ is **regular** if every point $x$ and every closed set $F$ with
$x \notin F$ have disjoint open neighbourhoods: open $U \ni x$ and
$V \supseteq F$ with $U \cap V = \emptyset$.

Equivalently, every neighbourhood of a point contains a closed neighbourhood of
that point.

## Conventions

- Some authors call this property T₃ and use "regular" for regular T₁ spaces;
  others use "regular" for this property and T₃ for regular T₁ spaces.
