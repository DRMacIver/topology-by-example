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
