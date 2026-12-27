---
name: 'Character and pseudocharacter'
order: 5
status: lean
lean: TopologyByExample.FiniteLevels.Point.characters
---
## Statement

When $k<n$, character and pseudocharacter both equal $|D|$.
This equality holds locally at each point below the top level.

## Proof

At such a point $s$ suppose a family of open sets has intersection
$\{s\}$. Shrink each to a basic neighbourhood of $s$. Every
$i\in D\setminus s$ must be forbidden by some test, for otherwise
$s\cup\{i\}$ belongs to the intersection. Each test forbids only
finitely many elements, so the family has size at least $|D|$.
The reverse bounds follow from the [weight](sizes.md).
$\blacksquare$
