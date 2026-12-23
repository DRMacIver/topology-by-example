---
name: Has a basis of compact open sets
aliases: [prespectral]
role: secondary
lean: PrespectralSpace X
lean_invariant: TopologyByExample.Homeomorph.prespectralSpace_iff
forms:
  adjective: prespectral
  predicate: has a basis of compact open sets
  negation: does not have a basis of compact open sets
  plural: have a basis of compact open sets
  plural_negation: do not have a basis of compact open sets
---
## Definition

A space $X$ **has a basis of compact open sets** (or is **prespectral**) if the collection of subsets of $X$ that are both open and compact is a base for its topology: for every open set $U \subseteq X$ and every $x \in U$, there exists a compact open set $K$ with $x \in K \subseteq U$.

## Motivation

A base of compact open sets makes a space [locally compact](../theorems/compact-open-basis-implies-locally-compact.md) in a combinatorial way, since every open set is a union of compact open ones. Among [Hausdorff](t2.md) spaces such a space is [zero-dimensional](../theorems/kc-compact-open-basis-implies-zero-dimensional.md), as with the [Cantor set](../spaces/cantor-set/index.md). The property is also one of the conditions defining [spectral](../theorems/spectral-implies-compact-open-basis.md) spaces, and it holds in every [Noetherian](../theorems/noetherian-implies-compact-open-basis.md) space.

## Conventions

In algebraic geometry, spaces with a basis of compact open sets are occasionally called zero-dimensional; here [zero-dimensional](zero-dimensional.md) always means having a base of clopen sets.
