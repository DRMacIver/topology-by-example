---
name: Cozero complemented
aliases: []
role: secondary
cross_ids:
  pi-base: P000061
lean: TopologyByExample.CozeroComplementedSpace X
lean_invariant: TopologyByExample.Homeomorph.cozeroComplementedSpace_iff
forms:
  adjective: cozero complemented
  predicate: is cozero complemented
  negation: is not cozero complemented
  plural: are cozero complemented
  plural_negation: are not cozero complemented
---
## Definition

A *[cozero set](../glossary/zero-and-cozero-sets.md)* in $X$ is a set $\{x \in X : f(x) \ne 0\}$ for some
continuous $f : X \to \mathbb{R}$. A space $X$ is **cozero complemented**
if for every cozero set $U$ there is a cozero set $V$ disjoint from $U$
such that $U \cup V$ is dense in $X$.

## Motivation

A cozero complemented space has many cozero sets: each one can be paired with a disjoint cozero set so that the two together are dense. Every [perfectly normal](../theorems/perfectly-normal-implies-cozero-complemented.md) space is cozero complemented, since there every open set is a cozero set, and so is every [basically disconnected](../theorems/basically-disconnected-implies-cozero-complemented.md) space. The property connects different disconnectedness conditions: an [F-space](f-space.md) that is cozero complemented is [basically disconnected](../theorems/f-space-cozero-complemented-implies-basically-disconnected.md).
