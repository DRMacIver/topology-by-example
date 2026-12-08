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

## Conventions

In algebraic geometry, spaces with a basis of compact open sets are occasionally called zero-dimensional; here [zero-dimensional](zero-dimensional.md) always means having a base of clopen sets.
