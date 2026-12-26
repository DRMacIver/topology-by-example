---
name: 'Has a locally finite base'
role: secondary
counted: false
lean: (TopologyByExample.HasLocallyFiniteBase X)
lean_invariant: TopologyByExample.HasLocallyFiniteBase.invariant
forms:
  noun: 'locally finite base'
  predicate: 'has a locally finite base'
  negation: 'has no locally finite base'
  plural: 'have a locally finite base'
  plural_negation: 'have no locally finite base'
---
## Definition

A space $X$ has a **locally finite base** if it has a base
$\mathcal B$ such that each point of $X$ has a neighbourhood
meeting only finitely many members of $\mathcal B$.

## Motivation

This is the single-family version of a
[σ-locally finite base](../theorems/locally-finite-base-implies-sigma-locally-finite-base.md).
The blocks of a [partition topology](../theorems/partition-topology-implies-locally-finite-base.md)
give such a base, even when the blocks are infinite. In a
[$T_0$ space](../theorems/locally-finite-base-t0-imply-locally-finite.md)
the condition forces the neighbourhoods themselves to be finite
after shrinking, since their points have distinct membership patterns
among the finitely many basic open sets they meet.
