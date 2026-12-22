---
name: Toronto
aliases: []
role: secondary
cross_ids:
  pi-base: P000219
lean: TopologyByExample.TorontoSpace X
lean_invariant: TopologyByExample.TorontoSpace.invariant
forms:
  adjective: Toronto
  predicate: is Toronto
  negation: is not Toronto
  plural: are Toronto
  plural_negation: are not Toronto
---
## Definition

A space $X$ is **Toronto** if every subset $Y\subseteq X$ with $|Y|=|X|$ is homeomorphic to $X$ in its subspace topology.

## Motivation

Toronto spaces exhibit an extreme form of self-similarity: every subspace of full cardinality reproduces the entire space up to homeomorphism. Every [discrete](discrete.md) space is trivially Toronto, and the Toronto problem asks whether there exists an uncountable non-discrete [Hausdorff](t2.md) Toronto space. Because the property severely restricts the subspace structure—for instance, a Hausdorff Toronto space of cardinality $\aleph_1$ must be [scattered](scattered.md)—it is a prominent test case in set-theoretic topology.
