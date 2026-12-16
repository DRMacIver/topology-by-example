---
name: 'Compactification of an injectively labelled almost disjoint family'
construction: base
lean:
  type: TopologyByExample.InjectiveMAD.Compactification
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
forms:
  subject: 'the compactification of an injectively labelled almost disjoint family'
---
## Definition

On $X=\mathcal P(\mathbb N)$ choose a maximal almost disjoint family of countably infinite subsets, called blocks. Assign each block $A$ a distinct label $\ell(A)\in X$. For instance, code an enumeration of $A$ by a subset of $\mathbb N\times\mathbb N$ and use a pairing function. Declare $U\subseteq X$ open when $A\setminus U$ is finite for every block with label in $U$.

Take the [one-point compactification](../../operators/one-point-compactification.md) of $X$.

## Description

Infinity belongs to the closure of the old space and [a countable subset suffices](countable-tightness.md) to see this. Yet [no sequence of old points converges to infinity](sequential.md). Every compact subset is [closed](kc-space.md).
