---
name: First countable
aliases: [satisfies the first axiom of countability]
cross_ids:
  steen-seebach: first-countable
  pi-base: P000028
  mathlib: FirstCountableTopology
lean: FirstCountableTopology X
lean_invariant: TopologyByExample.Homeomorph.firstCountableTopology_iff
references:
  - {source: steen-seebach-2e, locator: "p. 7", note: "definition, with a local base of open sets"}
forms:
  adjective: first countable
  predicate: is first countable
  negation: is not first countable
  plural: are first countable
  plural_negation: are not first countable
---
## Definition

A space $X$ is **first countable** if every point $x \in X$ has a countable
neighbourhood base: a countable family $\mathcal{B}_x$ of neighbourhoods of $x$
such that every neighbourhood of $x$ contains some member of $\mathcal{B}_x$.

The members of $\mathcal{B}_x$ may be assumed open: the interior of a
neighbourhood of $x$ is an open neighbourhood of $x$ contained in it, so
replacing each member by its interior gives a countable neighbourhood base of
open sets. They may also be assumed decreasing,
$B_0 \supseteq B_1 \supseteq \cdots$: since $X$ is a neighbourhood of $x$, the
family $\mathcal{B}_x$ is nonempty and can be enumerated, with repetitions if
finite, as $B_0, B_1, \dots$; replacing each $B_n$ by
$B_0 \cap \dots \cap B_n$, again an (open) neighbourhood of $x$ contained in
$B_n$, gives a decreasing countable neighbourhood base.

Equivalently, the neighbourhood filter of every point is countably generated. A
countable neighbourhood base generates it, and conversely the finite
intersections of a countable generating family (with the empty intersection
taken to be $X$) form a countable neighbourhood base.

## Motivation

First countability is the local countability condition that makes ordinary sequences sufficient to describe closure, continuity, and convergence at every point. It is shared by all [metrizable](metrizable.md) and [second-countable](second-countable.md) spaces, and sits at the top of the sequence-based convergence hierarchy above [Fréchet–Urysohn](frechet-urysohn.md), [sequential](sequential.md), and [countably tight](countable-tightness.md) spaces. Many pathologies of general topology—such as closures not captured by sequences or compact sets failing to be sequentially compact—require leaving the first-countable world.

## Conventions

- Some authors define first countability with a countable local base of open
  sets. This is equivalent, by the first remark above.
