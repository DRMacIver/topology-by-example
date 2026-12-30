---
name: 'A filter tree has countable π-character exactly when some countable set meets every filter member'
kind: general
concerns: {properties: [countable-pi-character, has-isolated-point]}
status: lean
lean: TopologyByExample.FilterTree.countable_pi_character_iff
---
## Statement

A [filter tree](filter-tree-monotonically-normal.md) for a proper
filter $\mathcal F$ has
[countable $\pi$-character](../properties/countable-pi-character.md)
if and only if some countable subset $D$ of the alphabet is
**positive**, meaning that it meets every member of $\mathcal F$.

## Proof

If such a $D$ exists, the child cones $C(sa)$ for $a\in D$ form a
countable local $\pi$-base at $s$, since every basic star at $s$
contains one.

Conversely, take a countable local $\pi$-base at the root. Each of
its nonempty open sets meets some child cone, even if it contains
the root, since the filter is proper. Choose one such letter per set.
Each star about the root contains a member of the $\pi$-base, so
one chosen letter lies in its allowed set. Thus the chosen letters
form a countable positive set. $\blacksquare$
