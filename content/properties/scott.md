---
name: Scott topology
aliases: [has the Scott topology]
role: secondary
counted: false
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

The Scott topology is the topology used on ordered sets in domain theory: continuous maps for it are the maps that preserve directed suprema. This property asks whether a given topology is the Scott topology of its own [specialisation preorder](../glossary/specialisation-preorder.md). Every [finite](../theorems/finite-implies-scott.md) space has it, and so does every [$C$-space that is a $d$-space](../theorems/c-space-d-space-implies-scott.md). Every space with the property is [locally path connected](../theorems/scott-implies-locally-path-connected.md), and a [T₁](t1.md) space with the property is discrete.

## Conventions

Some authors reserve the phrase "Scott space" for a [directed-complete partial order](../glossary/dcpo.md) equipped with its [Scott topology](../glossary/scott-topology.md), which corresponds here to having the Scott topology and being a [$d$-space](d-space.md).
