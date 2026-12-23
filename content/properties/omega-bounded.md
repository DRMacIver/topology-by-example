---
name: ω-bounded
aliases: [omega-bounded]
role: secondary
lean: "∀ s : Set X, s.Countable → IsCompact (closure s)"
lean_invariant: TopologyByExample.Homeomorph.omegaBounded_iff
forms:
  adjective: ω-bounded
  predicate: is ω-bounded
  negation: is not ω-bounded
  plural: are ω-bounded
  plural_negation: are not ω-bounded
---
## Definition

A space $X$ is **ω-bounded** if the closure of every countable subset of $X$ is
compact.

## Motivation

In an ω-bounded space every countable set lies in a compact one, so the space looks compact to any argument that uses only countably many points. The property lies between [compactness](../theorems/compact-implies-omega-bounded.md) and [countable compactness](../theorems/omega-bounded-implies-countably-compact.md). The [ordinal space $\omega_1$](../spaces/omega-one/index.md) and the [long line](../spaces/long-line/index.md) are ω-bounded but not compact. A [separable ω-bounded space is compact](../theorems/separable-omega-bounded-implies-compact.md).
