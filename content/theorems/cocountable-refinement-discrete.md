---
name: 'Cocountable refinements of locally countable spaces'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.locally-countable, result.discrete]
  - [~result.discrete, arg1.locally-countable]
status: lean
lean: TopologyByExample.CocountableRefinement.discrete_iff
lean_proof: >-
  ⟨TopologyByExample.CocountableRefinement.discrete_iff.mpr, TopologyByExample.CocountableRefinement.discrete_iff.mp⟩
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
of $X$ is [discrete](../properties/discrete.md) if and only if $X$ is
[locally countable](../properties/locally-countable.md).

## Proof

If each $x$ has a countable open neighbourhood $U$, delete
$U\setminus\{x\}$ from $U$ to obtain a refined open singleton.

Conversely, if $\{x\}$ is open in the refinement, take an original open
neighbourhood $U$ of $x$ with $U\setminus C=\{x\}$ for some countable
$C$. Then $U\subseteq C\cup\{x\}$ is countable. $\blacksquare$
