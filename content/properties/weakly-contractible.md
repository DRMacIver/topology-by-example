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

All homotopy groups of a weakly contractible space vanish, so it cannot be distinguished from a point by maps from spheres. Every [contractible](../theorems/contractible-implies-weakly-contractible.md) space is weakly contractible, and for [CW-complexes](../theorems/cw-complex-weakly-contractible-implies-contractible.md) the converse holds. It fails in general: the [long line](../spaces/long-line/index.md) is weakly contractible but not contractible. Every weakly contractible space is [acyclic](../theorems/weakly-contractible-implies-acyclic.md).
