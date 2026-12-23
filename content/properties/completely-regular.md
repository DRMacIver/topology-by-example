---
name: Completely regular
aliases: [T₃½]
cross_ids:
  steen-seebach: t3-half
  pi-base: P000012
  mathlib: CompletelyRegularSpace
lean: CompletelyRegularSpace X
lean_invariant: TopologyByExample.Homeomorph.completelyRegularSpace_iff
references:
  - {source: willard, locator: "14.8", note: "completely regular unbundled; a Tychonoff space is a completely regular T₁ space"}
  - {source: steen-seebach-2e, locator: "p. 14", note: "calls this property T₃½ and uses \"completely regular\" for completely regular T₀ spaces"}
forms:
  adjective: completely regular
  predicate: is completely regular
  negation: is not completely regular
  plural: are completely regular
  plural_negation: are not completely regular
---
## Definition

A space $X$ is **completely regular** if for every closed set $F \subseteq X$
and every point $x \notin F$ there is a continuous function
$f : X \to [0, 1]$ with $f(x) = 0$ and $f(y) = 1$ for every $y \in F$.

## Motivation

In a completely regular space the continuous real-valued functions determine the topology: the cozero sets form a base. It is the separation property shared by all [topological groups](../theorems/admits-group-implies-completely-regular.md), and with the [T₀](t0.md) axiom it describes the [Tychonoff](tychonoff-space.md) spaces. It implies [regularity](../theorems/completely-regular-implies-regular.md), and it holds in every [normal R₀](../theorems/normal-r0-implies-completely-regular.md) space, in particular in every normal Hausdorff space.

## Conventions

- Some authors call this property T₃½ and use "completely regular" for
  completely regular T₀ spaces. Others use "completely regular" for this property
  and T₃½ for completely regular T₁ spaces.
- A completely regular T₁ space is also called a *Tychonoff space*.
