---
name: Lexicographic plane
aliases: [lexicographic order on the plane]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LexicographicPlane.X
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle01
forms:
  subject: the lexicographic plane
---
## Definition

The **lexicographic plane** is the set $\mathbb{R}^2$ with the order topology of the lexicographic
order: $(x, y) < (x', y')$ when $x < x'$, or $x = x'$ and $y < y'$.

The open intervals $((x, a), (x, b))$ equal $\{x\} \times (a, b)$, so the topology is the product
of the discrete space $\mathbb{R}$ with the usual topology of $\mathbb{R}$: the space is a disjoint
union of continuum many copies of the real line.

## Description

The space is a [linearly orderable](linearly-orderable.md) topological group under coordinatewise
addition, since the product topology makes addition and negation continuous. It
[admits a topological group structure](admits-topological-group-structure.md) but
[has no countable dispersion set](has-countable-dispersion-set.md): removing a countable set
leaves a whole line $\{x\} \times \mathbb{R}$, which is connected and has more than one point.
