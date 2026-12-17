---
name: Regular Lindelöf separable anticompact spaces of cardinality above the continuum
origin: here
literature_search: 'We checked subspaces of the Stone–Čech compactification of the natural numbers, cofinal-flip constructions, and PFA cardinality bounds, without finding a ZFC example of a regular Lindelöf separable anticompact space of cardinality strictly greater than the continuum or a theorem excluding one.'
status: open
axioms: [pfa]
properties: [regular, t1, lindelof, separable, anticompact, cardinality-c, cardinality-less-than-c]
combinations:
  - [regular, t1, lindelof, separable, anticompact, ~cardinality-c, ~cardinality-less-than-c]
---
## Statement

Can one construct in ZFC a [regular](../properties/regular.md) [T₁](../properties/t1.md) [Lindelöf](../properties/lindelof.md) [separable](../properties/separable.md) [anticompact](../properties/anticompact.md) space whose cardinality is strictly greater than $\mathfrak{c}$ (neither [equal to $\mathfrak{c}$](../properties/cardinality-c.md) nor [less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md))?

## What is known

Every regular separable space has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md) and [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md), so any example has cardinality $2^{\mathfrak{c}}$ (or an intermediate cardinal when $2^{\mathfrak{c}} > \mathfrak{c}^+$). Under the [Proper Forcing Axiom](../axioms/pfa.md), every countably tight regular Hausdorff Lindelöf space of weight at most $\mathfrak{c}$ has [cardinality at most $\mathfrak{c}$](../theorems/pfa-lindelof-countable-tightness-weight.md), so any ZFC example cannot be countably tight.

At cardinality $\mathfrak{c}$, the [ultrafilter space from changes of single coordinates](../spaces/cofinal-flips/index.md) is a regular, T₁, Lindelöf, separable, extremally disconnected, anticompact space inside $\beta\mathbb{N}$ with uncountable tightness. That construction achieves the Lindelöf property by adjoining a single cluster point to a discrete subset of $\beta\mathbb{N} \setminus \mathbb{N}$; because every discrete subspace of a regular separable space has cardinality at most the weight $\mathfrak{c}$, the same mechanism cannot exceed cardinality $\mathfrak{c}$. Conversely, dropping the Lindelöf hypothesis yields [Novák’s space](../spaces/novak-space/index.md), which is a regular, T₁, separable, anticompact subspace of $\beta\mathbb{N}$ of cardinality $2^{\mathfrak{c}}$.

## Combinations decided

This question decides whether the following combination of properties is realised by a topological space in ZFC:

* [regular](../properties/regular.md), [T₁](../properties/t1.md), [Lindelöf](../properties/lindelof.md), [separable](../properties/separable.md), [anticompact](../properties/anticompact.md), [not of cardinality $\mathfrak{c}$](../properties/cardinality-c.md), and [not of cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md).
