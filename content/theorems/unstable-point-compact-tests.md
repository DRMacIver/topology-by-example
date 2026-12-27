---
name: Nullhomotopies of maps with relatively compact image after deleting an unstable point
kind: general
concerns:
  properties: [metrizable, compact]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.nullhomotopic
---
## Statement

Let $a$ be a [homotopically unstable point](unstable-point-localization.md)
of a metric space $X$. Let $f:Y\to X\setminus\{a\}$ be continuous, with
image contained in a compact subset $K$ of $X\setminus\{a\}$. If $f$
is nullhomotopic as a map to $X$, then it is nullhomotopic in
$X\setminus\{a\}$.

## Proof

The complement of $K$ in $X$ is an open neighbourhood of $a$.
[Localize](unstable-point-localization.md) a deformation to this
neighbourhood. Its last map $g:X\to X\setminus\{a\}$ fixes $K$
pointwise. Compose the given nullhomotopy with $g$ to obtain a
nullhomotopy in the punctured space, still starting at $f$.
$\blacksquare$
