---
name: Hereditarily Lindelöf
aliases: []
role: secondary
cross_ids:
  pi-base: P000131
  mathlib: HereditarilyLindelofSpace
lean: HereditarilyLindelofSpace X
lean_invariant: TopologyByExample.Homeomorph.hereditarilyLindelofSpace_iff
definition_note:
  note: >-
    The prose says that every subspace is Lindelöf; the formal definition says that every subset
    is a Lindelöf set (IsLindelof), which isLindelof_iff_lindelofSpace identifies with the subspace
    being a Lindelöf space. The page's open-subspace form is HereditarilyLindelofSpace.of_forall_isOpen
    (one direction; the other is immediate), and its union form is eq_open_union_countable.
  lean: [isLindelof_iff_lindelofSpace, HereditarilyLindelofSpace.of_forall_isOpen, eq_open_union_countable]
references:
  - {source: willard, locator: "16E", note: "definition"}
forms:
  adjective: hereditarily Lindelöf
  predicate: is hereditarily Lindelöf
  negation: is not hereditarily Lindelöf
  plural: are hereditarily Lindelöf
  plural_negation: are not hereditarily Lindelöf
---
## Definition

A space $X$ is **hereditarily Lindelöf** if every subspace of $X$ is
[Lindelöf](lindelof.md).

Equivalently, every open subspace of $X$ is Lindelöf. Suppose that every open
subspace is Lindelöf, let $S \subseteq X$, and let $\{U_i \cap S\}_{i \in I}$ be
a cover of $S$ by open sets of $S$, with each $U_i$ open in $X$. The union
$U = \bigcup_i U_i$ is open and covered by the $U_i$, so countably many of them
cover $U$, and their traces cover $S$.

Equivalently, every family $\{U_i\}_{i \in I}$ of open sets of $X$ has a
countable subfamily with the same union. If $X$ is hereditarily Lindelöf, the
$U_i$ cover the subspace $\bigcup_i U_i$, so countably many of them do.
Conversely, if this holds and $U \subseteq X$ is open, every cover of $U$ by
open subsets of $U$, which are open in $X$, has a countable subfamily with
union $U$; so every open subspace is Lindelöf.

## Motivation

The [Lindelöf](../theorems/hereditarily-lindelof-implies-lindelof.md) property is not inherited by subspaces: the [Tychonoff plank](../spaces/tychonoff-plank/index.md) is Lindelöf but has subspaces that are not. The hereditary property holds in every [second countable](../theorems/second-countable-implies-hereditarily-lindelof.md) space and in the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md). It has strong consequences for separation, because a [regular hereditarily Lindelöf space is perfectly normal](../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md). It should be compared with [hereditary separability](hereditarily-separable.md), with which it shares the consequence of [countable spread](../theorems/hereditarily-lindelof-implies-countable-spread.md).
