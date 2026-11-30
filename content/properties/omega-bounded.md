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
