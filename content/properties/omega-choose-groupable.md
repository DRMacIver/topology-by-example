---
name: Groupable ω-subcover property
aliases: ['$(\Omega\text{ choose }\Omega^{gp})$']
role: secondary
lean: (TopologyByExample.SelectionPrinciples.OmegaChooseGroupable X)
lean_invariant: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.invariant
forms:
  noun: the groupable ω-subcover property
  predicate: has the groupable ω-subcover property
  negation: does not have the groupable ω-subcover property
  plural: have the groupable ω-subcover property
  plural_negation: do not have the groupable ω-subcover property
---
## Definition

An $\omega$-cover of $X$ consists of proper open sets such that each
finite subset of $X$ is contained in one member. It is **groupable**
if it can be partitioned into nonempty finite blocks
$\mathcal B_n$, $n\in\mathbb N$, so that for every finite
$F\subseteq X$, all but finitely many blocks $\mathcal B_n$ contain
a member $U\in\mathcal B_n$ with $F\subseteq U$.

A space has the **groupable ω-subcover property** if every
$\omega$-cover contains a groupable $\omega$-cover.

## Motivation

This property strengthens the [$\omega$-Lindelöf](../theorems/omega-choose-groupable-implies-omega-lindelof.md) property: it asks not only for a countable ω-subcover but for one whose members can be arranged in finite blocks, almost all of which deal with any given finite set. It holds in every [K-analytic](../theorems/k-analytic-implies-omega-choose-groupable.md) space, so in particular in every [Polish](../theorems/polish-implies-omega-choose-groupable.md) and every [σ-compact](../theorems/sigma-compact-implies-omega-choose-groupable.md) one. The [cocountable topology on the reals](../spaces/cocountable-reals/index.md) has the property but is not K-analytic.
