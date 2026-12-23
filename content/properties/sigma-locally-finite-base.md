---
name: Has a σ-locally finite base
aliases: []
role: main
cross_ids:
  steen-seebach: sigma-locally-finite-base
  pi-base: P000054
lean: TopologyByExample.SigmaLocallyFiniteBase X
lean_invariant: TopologyByExample.Homeomorph.sigmaLocallyFiniteBase_iff
references:
  - {source: steen-seebach-2e, locator: "p. 37", note: "definition"}
forms:
  noun: σ-locally finite base
  predicate: has a σ-locally finite base
  negation: has no σ-locally finite base
  plural: have a σ-locally finite base
  plural_negation: have no σ-locally finite base
---
## Definition

A family $\mathcal{F}$ of subsets of a space $X$ is *locally finite* if every
point of $X$ has a neighbourhood meeting only finitely many members of
$\mathcal{F}$. A space $X$ **has a σ-locally finite base** if its topology has
a base $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ where each
family $\mathcal{B}_n$ is locally finite.

## Motivation

This is the condition on a base that characterises metrizability among regular Hausdorff spaces: a [regular space with a σ-locally finite base is pseudometrizable](../theorems/regular-sigma-locally-finite-base-implies-pseudometrizable.md), and every [metrizable](../theorems/metrizable-implies-sigma-locally-finite-base.md) space has such a base. A countable base is a special case, so the property generalises [second countability](../theorems/second-countable-implies-sigma-locally-finite-base.md) to spaces that need not be separable, such as uncountable [discrete](../theorems/discrete-implies-sigma-locally-finite-base.md) ones. Without regularity it is much weaker than metrizability: the [cofinite topology on the natural numbers](../spaces/cofinite-naturals/index.md) has a countable base.
