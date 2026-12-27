---
name: "Every subset is $G_\\delta$"
aliases: ["Q-space", "every subset is Fσ"]
role: secondary
counted: false
lean: (TopologyByExample.EverySubsetGDelta X)
lean_invariant: TopologyByExample.EverySubsetGDelta.invariant
forms:
  noun: "the Q-space property"
  predicate: "is a Q-space"
  negation: "is not a Q-space"
  plural: "are Q-spaces"
  plural_negation: "are not Q-spaces"
---
## Definition

A space $X$ is a **Q-space** if every subset of $X$ is a countable
intersection of open sets. Equivalently, every subset is a countable
union of closed sets, by taking complements.

## Motivation

The [$G_\delta$ space](gdelta-space.md) condition tests just the
closed sets. Requiring all subsets to be $G_\delta$ has stronger
consequences. For example, a [compact Hausdorff Q-space](../theorems/compact-t2-every-subset-gdelta-imply-countable.md)
is countable. All [σ-closed-discrete](../theorems/sigma-closed-discrete-implies-every-subset-gdelta.md)
spaces are Q-spaces, including [arbitrarily large discrete spaces](../theorems/discrete-implies-sigma-closed-discrete.md).
