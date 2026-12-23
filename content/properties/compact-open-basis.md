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

Having a basis of compact open sets is one of the defining ingredients of a [spectral](spectral.md) space, alongside compactness, [sobriety](sober.md), and [coherence](coherent.md). In [Hausdorff](t2.md) spaces every compact set is closed, so a basis of compact open sets strengthens [zero-dimensionality](zero-dimensional.md) and forces the space to be [locally compact](locally-compact.md), as in the [Cantor set](../spaces/cantor-set/index.md) and other Stone spaces.

## Conventions

In algebraic geometry, spaces with a basis of compact open sets are occasionally called zero-dimensional; here [zero-dimensional](zero-dimensional.md) always means having a base of clopen sets.
