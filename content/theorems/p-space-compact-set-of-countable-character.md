---
name: 'Compact sets of countable character in P-spaces'
kind: general
concerns:
  properties: [p-space, has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.HasCompactSetOfCountableCharacter.iff_compact_open
---
## Statement

A [P-space](../properties/p-space.md) has a
[nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md)
if and only if it has a nonempty compact open set.

## Proof

A compact open set forms its own one-member outer base.

Conversely, let $K$ be nonempty and compact with a countable outer
base of open sets. The intersection $S$ of these sets is open by the
P-space axiom. It equals the intersection of all open supersets of $K$.
An open cover of $S$ has a finite subfamily covering $K$, and the union
of that subfamily must therefore contain $S$. Thus $S$ is compact. $\blacksquare$
