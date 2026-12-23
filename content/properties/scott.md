---
name: Scott topology
aliases: [has the Scott topology]
role: secondary
lean: TopologyByExample.ScottTopologySpace X
lean_invariant: TopologyByExample.Homeomorph.scottTopologySpace_iff
forms:
  adjective: Scott-topologised
  predicate: has the Scott topology
  negation: does not have the Scott topology
  plural: have the Scott topology
  plural_negation: do not have the Scott topology
---
## Definition

In a topological space $X$ with [specialisation preorder](../glossary/specialisation-preorder.md) $x \le_\tau y \iff x \in \overline{\{y\}}$, a subset $U \subseteq X$ is *[Scott-open](../glossary/scott-topology.md)* if it is upward-closed under $\le_\tau$ and meets every nonempty directed subset $D \subseteq X$ that has a least upper bound $s$ in $(X, \le_\tau)$ with $s \in U$.

A space $X$ **has the Scott topology** if its open subsets are precisely the Scott-open subsets of $(X, \le_\tau)$.

## Motivation

The Scott topology is the canonical topology on partially ordered sets in domain theory and denotational semantics, where continuous maps coincide with functions that preserve directed suprema. It is a non-Hausdorff [T₀](t0.md) topology (when the specialisation preorder is antisymmetric) that coarsens the [Alexandrov](alexandrov.md) topology by requiring open sets to respect directed joins. Together with the [$d$-space](d-space.md) and [sober](sober.md) conditions, it links order theory with general topology and locale theory.

## Conventions

Some authors reserve the phrase "Scott space" for a [directed-complete partial order](../glossary/dcpo.md) equipped with its [Scott topology](../glossary/scott-topology.md), which corresponds here to having the Scott topology and being a [$d$-space](d-space.md).
