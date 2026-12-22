---
name: Regular Lindelöf extremally disconnected anticompact spaces failing the countable chain condition
origin: here
literature_search: 'We checked results on Lindelöf extremally disconnected spaces, Iliadis absolutes, and ultrafilter extensions of discrete spaces, without finding a ZFC example of a regular Lindelöf extremally disconnected anticompact space failing the countable chain condition or a theorem ruling one out.'
status: open
axioms: [ch]
properties: [regular, t1, lindelof, countable-chain-condition, extremally-disconnected, anticompact]
combinations:
  - [regular, t1, lindelof, ~countable-chain-condition, extremally-disconnected, anticompact]
---
## Statement

Can one construct in ZFC a [regular](../properties/regular.md) [T₁](../properties/t1.md) [Lindelöf](../properties/lindelof.md) [extremally disconnected](../properties/extremally-disconnected.md) [anticompact](../properties/anticompact.md) space failing the [countable chain condition](../properties/countable-chain-condition.md)?

## What is known

Under the [continuum hypothesis](../axioms/ch.md), every Lindelöf extremally disconnected space of [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) [satisfies the countable chain condition](../theorems/ch-lindelof-extremally-disconnected-cardinality-at-most-2-to-c-implies-ccc.md). Consequently any ZFC example must have cardinality strictly greater than $2^{\mathfrak{c}}$ under the continuum hypothesis.

Dropping anticompactness yields the [Iliadis absolute of the Stone–Čech compactification of an uncountable discrete space times the rationals](../spaces/iliadis-beta-uncountable-rationals/index.md), which is regular, T₁, Lindelöf, extremally disconnected, fails the countable chain condition, and has cardinality strictly greater than $2^{\mathfrak{c}}$, but contains infinite compact subspaces. Dropping extremal disconnectedness allows one-point Lindelöfications of uncountable discrete spaces, and dropping the failure of the countable chain condition yields the [ultrafilter space from changes of single coordinates](../spaces/cofinal-flips/index.md). Taking the Iliadis absolute of a one-point Lindelöfication of a discrete space $\kappa$ produces $\kappa \cup U_\kappa \subseteq \beta\kappa$, where $U_\kappa$ is the compact remainder of ultrafilters containing no countable sets; retaining Lindelöfness on a subspace $\kappa \cup S$ requires $S$ to be dense and Lindelöf in $U_\kappa$, and avoiding every copy of $\beta\mathbb{N}$ inside $U_\kappa$ remains open.

## Combinations decided

This question decides whether the following combination of properties is realised by a topological space in ZFC:

* [regular](../properties/regular.md), [T₁](../properties/t1.md), [Lindelöf](../properties/lindelof.md), [not satisfying the countable chain condition](../properties/countable-chain-condition.md), [extremally disconnected](../properties/extremally-disconnected.md), and [anticompact](../properties/anticompact.md).
