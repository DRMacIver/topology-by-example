---
name: Hurewicz
aliases: ['$U_{\mathrm{fin}}(\mathcal O,\Gamma)$', Hurewicz covering property]
role: secondary
counted: false
lean: (TopologyByExample.SelectionPrinciples.Hurewicz X)
lean_invariant: TopologyByExample.SelectionPrinciples.Hurewicz.invariant
forms:
  adjective: Hurewicz
  predicate: is Hurewicz
  negation: is not Hurewicz
  plural: are Hurewicz
  plural_negation: are not Hurewicz
---
## Definition

A space $X$ is **Hurewicz** if for every sequence $(\mathcal U_n)_{n\in\mathbb N}$
of open covers of $X$, each without a finite subcover, there are finite
$\mathcal F_n\subseteq\mathcal U_n$ such that the family
$\{\bigcup\mathcal F_n:n\in\mathbb N\}$ is infinite and each point of $X$
belongs to all but finitely many of its members.

## Motivation

The [indexed formulation](../theorems/hurewicz-indexed-selections.md) allows arbitrary
open covers and asks that each point be covered in every sufficiently late round.
This strengthens the [Menger property](../theorems/hurewicz-implies-menger.md),
where one successful round per point suffices. Every
[σ-compact space](../theorems/sigma-compact-hurewicz.md) is Hurewicz.
Among subsets of the real line there are both
[Hurewicz spaces that are not σ-compact](../theorems/hurewicz-finite-power-real-example.md)
and [Menger spaces that are not Hurewicz](../theorems/menger-not-hurewicz-real-example.md).
