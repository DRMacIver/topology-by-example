---
name: Gerlits–Nagy γ property
aliases: [Gerlits–Nagy γ-space, γ-space in the sense of Gerlits and Nagy, '$\binom{\Omega}{\Gamma}$', '$S_1(\Omega,\Gamma)$']
role: secondary
counted: false
lean: (TopologyByExample.SelectionPrinciples.OmegaGamma X)
lean_invariant: TopologyByExample.SelectionPrinciples.OmegaGamma.invariant
forms:
  noun: the Gerlits–Nagy γ property
  predicate: has the Gerlits–Nagy γ property
  negation: does not have the Gerlits–Nagy γ property
  plural: have the Gerlits–Nagy γ property
  plural_negation: do not have the Gerlits–Nagy γ property
---
## Definition

An $\omega$-cover of $X$ is a family of proper open sets such that each finite
subset of $X$ lies in one member. A $\gamma$-cover is an infinite family of proper
open sets such that each point belongs to all but finitely many members.

A space has the **Gerlits–Nagy γ property** if every $\omega$-cover contains
a $\gamma$-cover.

## Motivation

[Equivalently](../theorems/gamma-cover-diagonal-selection.md), from each of a sequence
of $\omega$-covers one can choose one member so that the resulting family is a
$\gamma$-cover. This strengthens [ω-Rothberger selection](../theorems/gamma-space-implies-omega-rothberger.md).
For a completely regular space $X$, the property
[characterizes](../theorems/gerlits-nagy-pointwise-functions.md)
the Fréchet–Urysohn property of the space of continuous real functions on $X$
with the topology of pointwise convergence.
