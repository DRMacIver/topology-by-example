---
name: Sum of uniquely homogeneous graphs of all prime exponents with infinite rows
family: prime-graph-sums
hypothesis: [infinite-rows]
hypothesis_phrase: '$L$ is infinite'
order: 2
witness:
  L: ℕ
example: '$L=\mathbb N$'
example_name: 'the sum of uniquely homogeneous graphs of all prime exponents with infinite rows'
construction: base
conditions:
  - {condition: nontrivial, status: lean, lean: instance}
forms:
  subject: a sum of uniquely homogeneous graphs of all prime exponents with infinite rows
---
## Definition

Let $L$ be a countably infinite set, for example $L=\mathbb N$. For every prime number $p$ take the
[quadratic transversal graph](../../families/quadratic-transversal-graphs/index.md) over the field with $p$ elements, with this set $L$, with a set $D$ that has one element
and without reflected coordinates. The space is the [sum of these graphs](../../families/prime-graph-sums/index.md).

## Description

Every homeomorphism [preserves the summands](../../families/prime-graph-sums/results/homeomorphisms.md). The homeomorphism group is [abelian](../../families/prime-graph-sums/values/abelian-homeomorphism-group.md), but
[not a torsion group](../../families/prime-graph-sums/values/torsion-homeomorphism-group.md).
With the compact-open topology this group is [not a topological group](../../families/prime-graph-sums/values/not-compact-open-homeo-group.md).
The orbits are [open](../../families/prime-graph-sums/values/open-orbits.md), and there are [infinitely many](../../families/prime-graph-sums/values/finitely-many-orbits.md).
