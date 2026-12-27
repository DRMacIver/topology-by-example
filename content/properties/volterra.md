---
name: Volterra
aliases: [Volterra space]
role: secondary
counted: false
lean: (TopologyByExample.VolterraSpace X)
lean_invariant: TopologyByExample.VolterraSpace.invariant
forms:
  adjective: Volterra
  predicate: is Volterra
  negation: is not Volterra
  plural: are Volterra
  plural_negation: are not Volterra
---
## Definition

A space $X$ is **Volterra** if $A\cap B$ is dense in $X$ whenever
$A$ and $B$ are dense $G_\delta$ subsets of $X$.

## Motivation

In a [Baire space](../theorems/baire-implies-volterra.md) every
countable intersection of dense $G_\delta$ sets is dense. The Volterra
property tests just two sets at a time. It also follows from
[submaximality](../theorems/submaximal-implies-volterra.md), which
makes all dense sets open. A space is Volterra exactly when each
nonempty open subspace is
[weakly Volterra](../theorems/volterra-iff-open-weakly-volterra.md).
