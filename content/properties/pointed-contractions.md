---
name: Pointed contractions at every point
aliases: []
role: secondary
counted: false
lean: "∀ x : X, (ContinuousMap.id X).HomotopicRel (ContinuousMap.const X x) {x}"
forms:
  noun: a pointed contraction at every point
  predicate: admits a pointed contraction at every point
  negation: lacks a pointed contraction at some point
  plural: admit a pointed contraction at every point
  plural_negation: lack a pointed contraction at some point
---
## Definition

A **pointed contraction** of $X$ at $x\in X$ is a homotopy from the
identity to the constant map with value $x$ that fixes $x$ throughout.
We require such a contraction at every point of $X$.

## Description

For a nonempty space this implies [contractibility](contractible.md).
The condition on the basepoint allows a contraction on one summand of a
[wedge](../operators/wedge.md) to extend by the identity on the other.
