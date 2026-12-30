---
name: 'Alexandrov topology on the lexicographic direct sum over $\omega_1$'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AlexandrovLexSum.Space
  module: TopologyByExample.Spaces.AlexandrovLexSum
forms:
  subject: 'the Alexandrov topology on the lexicographic direct sum over $\omega_1$'
---
## Definition

Let $G$ be the additive group of finitely supported functions from
$\omega_1$ to $\mathbb Z$. Order two distinct functions by their values
at the **largest** coordinate where they differ. Give $G$ the topology
of all upward closed sets. Thus the least neighbourhood of $x$ is
$[x,\infty)$.

## Description

Every sequence has a common lower bound, and
[converges to that bound](sequentially-compact.md).
[Translations act transitively](homogeneous.md). The principal upper
rays [distinguish points](t0.md), but the positive unit vector at
coordinate zero [fails to be a closed point](t1.md).

Compare the [upper topology on the same ordered group](../upper-topology-lex-direct-sum-omega-one-z/index.md),
in which a nonempty open set must have no least element.
