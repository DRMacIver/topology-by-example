---
name: 'Every door space is strongly zero-dimensional'
kind: implication
hypotheses: [door]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.DoorSpace.stronglyZeroDimensional
---
## Statement

Every [door space](../properties/door.md) is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Two nonisolated points $x,y$ cannot have disjoint open neighbourhoods
$U,V$. Otherwise $\{x\}\cup(V\setminus\{y\})$ would be neither open
at $x$ nor closed at $y$. Therefore every continuous real-valued function
takes at most one value on the nonisolated points. The
[level cut criterion](countable-nonisolated-image-implies-strongly-zero-dimensional.md)
gives the claim. $\blacksquare$
