---
name: Cofinite-point extension
arity: 1
lean: "TopologyByExample.CofinitePoint {arg1}"
notation: 'E({arg1})'
phrase: "the cofinite-point extension of {arg1}"
---
## Definition

The **cofinite-point extension** $E(X)$ of a space $X$ is the set
$X\cup\{p\}$, where $p$ is a new point. A set $U$ is open if
$U\cap X$ is open in $X$ and, whenever $p\in U$, its complement is finite.

The trace condition passes to arbitrary unions and finite intersections.
A union containing $p$ includes a member containing $p$, so its complement
is finite. A finite intersection containing $p$ has complement a finite
union of finite sets. This defines a topology with $X$ as an open subspace.
When $X$ is T₁, every cofinite set containing $p$ is open.

## Notes

[Every subset containing $p$ is compact](../theorems/cofinite-point-compact.md).
The extension preserves and reflects
[core-compactness](../theorems/cofinite-point-core-compact.md),
[local compactness](../theorems/cofinite-point-locally-compact.md)
and the [Baire property](../theorems/cofinite-point-baire.md).
