---
name: Discrete covers of compact Hausdorff $\Delta$-spaces
origin: here
status: open
literature_search: 'A search found a question asking for a countable cover by Eberlein compacta, but the results on discrete covers of compact $\Delta$-spaces did not settle this weaker requirement.'
properties: [compact, t2, delta-set-space, sigma-discrete, weakly-sigma-discrete]
combinations:
  - [compact, t2, delta-set-space, ~sigma-discrete]
  - [compact, t2, delta-set-space, ~weakly-sigma-discrete]
references:
  - source: leiderman-szeptycki-2023-delta
    locator: 'Problem 5.6, p. 12'
    note: 'The question there asks for a countable union of Eberlein compacta.'
---
## Statement

Must every [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) [$\Delta$-space](../properties/delta-set-space.md)
be [σ-discrete](../properties/sigma-discrete.md)?

## Two kinds of cover

In this question one can equally well require a cover by discrete
subspaces whose finite initial unions are closed. Indeed, a σ-discrete
$T_0$ $\Delta$-space is
[weakly σ-discrete](../theorems/delta-set-space-sigma-discrete-t0-imply-weakly-sigma-discrete.md),
and the [converse](../theorems/weakly-sigma-discrete-implies-sigma-discrete.md)
needs no hypotheses.

## A sufficient condition

A compact Hausdorff $\Delta$-space is
[scattered](../theorems/weakly-locally-compact-t2-delta-set-space-imply-scattered.md).
Suppose it is the union of countably many Eberlein compact subspaces.
Each subspace is still scattered, since every nonempty subset has
a relatively isolated point. Each is also
[Corson compact](../theorems/eberlein-compact-implies-corson-compact.md)
and hence [weakly σ-discrete](../theorems/corson-compact-scattered-imply-weakly-sigma-discrete.md).
Taking all these discrete layers together gives a countable cover
of the original space by discrete subspaces.
