---
name: Gerlits–Nagy δ property
aliases: [δ-space, Gerlits–Nagy δ-space, lower limit property for ω-covers]
role: secondary
counted: false
lean: (TopologyByExample.SelectionPrinciples.GerlitsNagyDelta X)
lean_invariant: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.invariant
forms:
  noun: the Gerlits–Nagy δ property
  predicate: has the Gerlits–Nagy δ property
  negation: does not have the Gerlits–Nagy δ property
  plural: have the Gerlits–Nagy δ property
  plural_negation: do not have the Gerlits–Nagy δ property
---
## Definition

An $\omega$-cover of $X$ is a family of proper open sets such that each finite
subset of $X$ lies in one member. The lower limit of a sequence of subsets is
$$
\liminf_n A_n=\bigcup_{n\in\mathbb N}\bigcap_{k\ge n} A_k.
$$
A space $X$ has the **Gerlits–Nagy δ property** if, for every $\omega$-cover
$\mathcal U$ of $X$, every family of subsets of $X$ containing $\mathcal U$
and closed under lower limits of sequences contains $X$.

## Motivation

With the [γ property](../theorems/gerlits-nagy-delta.md), a single sequence
from the cover has lower limit $X$. Allowing iteration of the lower limit
operation still guarantees [groupable ω-subcovers](../theorems/delta-space-implies-omega-choose-groupable.md).
In [metacompact spaces](../theorems/delta-space-metacompact-implies-rothberger.md)
the δ property gives Rothberger selection. In
[regular spaces](../theorems/delta-space-regular-implies-omega-rothberger.md)
it gives ω-Rothberger selection.
Under the continuum hypothesis there is a
[set of reals](../theorems/delta-not-gamma-ch.md) with the δ property
that fails the γ property.
