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

Being $\omega$-bounded is a strong compactness-like property that lies strictly between [compactness](compact.md) and [countable compactness](countably-compact.md). Any [separable](separable.md) $\omega$-bounded space is immediately compact, so non-compact examples must be non-separable, such as the [long line](../spaces/long-line/index.md) and the [open long ray](../spaces/open-long-ray/index.md). Unlike countable compactness, $\omega$-boundedness is preserved by arbitrary products.
