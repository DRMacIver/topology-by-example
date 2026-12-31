---
name: 'σ-relative compactness from point-countable refinements and a weak base at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.weakly-first-countable, ~arg1.submetacompact, arg1.sigma-relatively-compact]
  - [~result.weakly-first-countable, ~arg1.countably-metacompact, ~arg1.meta-lindelof, arg1.sigma-relatively-compact]
status: lean
lean: TopologyByExample.OnePointTests.lindelof_of_stars
lean_proof: >-
  ⟨fun w s ↦ @TopologyByExample.OnePointTests.sigma_submeta X t w s,
  fun w c m ↦ @TopologyByExample.OnePointTests.sigma_meta X t w c m⟩
---
## Statement

Suppose the [one-point compactification](../operators/one-point-compactification.md)
of $X$ is [weakly first countable](../properties/weakly-first-countable.md).
Then $X$ is [σ-relatively compact](../properties/sigma-relatively-compact.md)
if it is [submetacompact](../properties/submetacompact.md) or if it is
both [countably metacompact](../properties/countably-metacompact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

In both cases the closure of every singleton is compact. The proofs
for [submetacompact spaces](t0-submetacompact-nonempty-implies-has-closed-point.md)
and [countably metacompact meta-Lindelöf spaces](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md)
use $T_0$ only after establishing compactness.

To see that $X$ is Lindelöf, consider an open cover.
Take open refinements $\mathcal V_n$ such that each point belongs
to at most countably many members of some $\mathcal V_n$.
In the meta-Lindelöf case repeat a single point-countable refinement.
Write $S_n$ for the set of points at which $\mathcal V_n$ has this
countability property.

By Zorn's lemma choose a maximal $C_n\subseteq S_n$ meeting each
member of $\mathcal V_n$ at most once. Unions of chains preserve
this condition. Every compact set meets $C_n$ finitely by taking
a finite subcover, so $C_n$ is
[countable](one-point-weak-compact-specialisations.md).
Only countably many members of $\mathcal V_n$ meet $C_n$, and by
maximality they cover $S_n$. Over all $n$ they cover $X$.
Replacing them by containing members of the original cover gives
a countable subcover.

Now the [relative compactness test](one-point-weak-relative-stages.md)
applies because each singleton has compact closure. $\blacksquare$
