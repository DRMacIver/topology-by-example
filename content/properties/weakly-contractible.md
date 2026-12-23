---
name: Weakly contractible
role: secondary
cross_ids:
  pi-base: P000242
lean: TopologyByExample.LocalHomotopy.WeakContractible (X)
lean_invariant: TopologyByExample.LocalHomotopy.WeakContractible.congr
forms:
  adjective: weakly contractible
  predicate: is weakly contractible
  negation: is not weakly contractible
  plural: are weakly contractible
  plural_negation: are not weakly contractible
---
## Definition

A space $X$ is **weakly contractible** if it is nonempty and every
continuous map $S^n \to X$ is homotopic to a constant map for every integer
$n \geq 0$. The case $n=0$ says that any two points can be joined by a path.

## Motivation

Weak contractibility means that a nonempty space has trivial homotopy groups in
every dimension, so it cannot be distinguished from a point by maps from
spheres. Every [contractible](contractible.md) space is weakly contractible, and
by Whitehead's theorem the two coincide for [CW complexes](cw-complex.md), though
non-contractible weakly contractible spaces exist in general.
