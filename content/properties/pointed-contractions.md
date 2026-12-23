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

## Motivation

A [contractible](contractible.md) space can be contracted to any of its points, but the point may have to move during the contraction. This property excludes that. It holds in the [real line](../spaces/real-line/index.md) and in every [contractible topological group](../theorems/contractible-topological-group-pointed-contractions.md). It implies the local condition [$LC$](../theorems/pointed-contractions-imply-lc.md), so the [comb space](../spaces/comb-space/index.md) does not have it, although it is contractible.

## Description

For a nonempty space this implies [contractibility](contractible.md).
The condition on the basepoint allows a contraction on one summand of a
[wedge](../operators/wedge.md) to extend by the identity on the other.
