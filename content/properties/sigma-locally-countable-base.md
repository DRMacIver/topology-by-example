---
name: 'Has a σ-locally countable base'
role: secondary
counted: false
lean: (TopologyByExample.HasSigmaLocallyCountableBase X)
lean_invariant: TopologyByExample.HasSigmaLocallyCountableBase.invariant
forms:
  noun: 'σ-locally countable base'
  predicate: 'has a σ-locally countable base'
  negation: 'has no σ-locally countable base'
  plural: 'have a σ-locally countable base'
  plural_negation: 'have no σ-locally countable base'
---
## Definition

A space $X$ has a **σ-locally countable base** if it has a base
$\mathcal B=\bigcup_{n\in\mathbb N}\mathcal B_n$ such that every
point has, for each $n$, a neighbourhood meeting only countably
many members of $\mathcal B_n$. The neighbourhood may depend on $n$.

## Motivation

The base is [point-countable](../theorems/sigma-locally-countable-base-implies-point-countable-base.md).
On a [weakly Lindelöf space](../theorems/sigma-locally-countable-base-weakly-lindelof-imply-second-countable.md)
the neighbourhoods for a single family have a countable subfamily with
dense union, enough to count the entire family. On an
[Alexandrov space](../theorems/sigma-locally-countable-base-alexandrov-imply-locally-countable-base.md)
the least neighbourhood works for all the families at once.
