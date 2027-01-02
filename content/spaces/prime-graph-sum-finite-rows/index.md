---
name: Sum of uniquely homogeneous graphs of all prime exponents with finite rows
family: prime-graph-sums
hypothesis: [finite-rows]
hypothesis_phrase: '$L$ is finite'
order: 1
witness:
  L: Unit
example: '$L=\{0\}$'
example_name: 'the sum of uniquely homogeneous graphs of all prime exponents with finite rows'
construction: base
conditions:
  - {condition: nontrivial, status: lean, lean: instance}
forms:
  subject: a sum of uniquely homogeneous graphs of all prime exponents with finite rows
---
## Definition

Let $L$ be a nonempty finite set, for example $L=\{0\}$. For every prime number $p$ take the
[quadratic transversal graph](../../families/quadratic-transversal-graphs/index.md) over the field with $p$ elements, with this set $L$, with a set $D$ that has one element
and without reflected coordinates. The space is the [sum of these graphs](../../families/prime-graph-sums/index.md).

## Description

Every homeomorphism [preserves the summands](../../families/prime-graph-sums/results/homeomorphisms.md). The homeomorphism group is [abelian](../../families/prime-graph-sums/values/abelian-homeomorphism-group.md), but
[not a torsion group](../../families/prime-graph-sums/values/torsion-homeomorphism-group.md).
With the compact-open topology this group is [a topological group](../../families/prime-graph-sums/values/compact-open-homeo-group.md).
The orbits are [open](../../families/prime-graph-sums/values/open-orbits.md), and there are [infinitely many](../../families/prime-graph-sums/values/finitely-many-orbits.md).
