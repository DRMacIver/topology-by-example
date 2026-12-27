---
name: "$\\Delta$-space"
aliases: ["capital Delta-space", "Δ-space"]
role: secondary
counted: false
lean: (TopologyByExample.DeltaSetSpace X)
lean_invariant: TopologyByExample.DeltaSetSpace.invariant
forms:
  noun: "the $\\Delta$ property"
  predicate: "is a $\\Delta$-space"
  negation: "is not a $\\Delta$-space"
  plural: "are $\\Delta$-spaces"
  plural_negation: "are not $\\Delta$-spaces"
---
## Definition

A space $X$ is a **$\Delta$-space** if for every decreasing sequence
$(H_n)_{n\in\mathbb N}$ of subsets of $X$ with empty intersection,
there are open sets $V_n\supseteq H_n$ with
$\bigcap_{n\in\mathbb N}V_n=\varnothing$.

## Motivation

This strengthens [countable metacompactness](../theorems/delta-set-space-implies-countably-metacompact.md)
by allowing arbitrary decreasing sequences in place of sequences
of closed sets. Every [Q-space](../theorems/every-subset-gdelta-implies-delta-set-space.md)
is a $\Delta$-space. In the presence of countable compactness
and the Urysohn separation axiom, the property forces
[scatteredness](../theorems/countably-compact-urysohn-delta-set-space-imply-scattered.md).

The [Gerlits–Nagy $\delta$ property](delta-space.md) concerns
lower limits of open covers.
