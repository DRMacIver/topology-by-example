---
name: Removing a homotopically unstable point preserves singular homology
kind: general
concerns:
  properties: [metrizable, trivial-first-homology, finitely-generated-homology, acyclic, euler-characteristic-zero]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.bijective_singularHomologyMap
---
## Statement

If $a$ is a [homotopically unstable point](unstable-point-localization.md)
of a metric space $X$, the inclusion $i:X\setminus\{a\}\to X$ induces
an isomorphism on singular homology in every degree over every
commutative ring.

## Proof

The last map of a small deformation gives $g:X\to X\setminus\{a\}$
with $i\circ g$ homotopic to the identity. Thus $i_*g_*$ is the
identity. Given any compact subset of the punctured space, we may
[choose the deformation](unstable-point-localization.md) to fix it.
This gives [injectivity on homology](homology-injection-compact-retractions.md),
as each class is supported on some such compact subset. $\blacksquare$
