---
name: Completely normal
aliases: [hereditarily normal, T₅]
cross_ids:
  steen-seebach: t5
  pi-base: P000014
  mathlib: CompletelyNormalSpace
lean: CompletelyNormalSpace X
lean_invariant: TopologyByExample.Homeomorph.completelyNormalSpace_iff
definition_note:
  note: >-
    The prose speaks of disjoint open sets containing two separated sets; the formal definition
    says that their neighbourhood filters (𝓝ˢ) are disjoint. separatedNhds_iff_disjoint identifies
    the two. The page's "Equivalently" (every subspace is normal) is
    completelyNormalSpace_iff_forall_normalSpace.
  lean: [separatedNhds_iff_disjoint, completelyNormalSpace_iff_forall_normalSpace]
references:
  - {source: willard, locator: "15B", note: "defines completely normal as hereditarily normal, with the separated-sets form as an exercise"}
  - {source: steen-seebach-2e, locator: "p. 12", note: "calls this property T₅ and uses \"completely normal\" for completely normal T₁ spaces"}
forms:
  adjective: completely normal
  predicate: is completely normal
  negation: is not completely normal
  plural: are completely normal
  plural_negation: are not completely normal
---
## Definition

Two sets $A, B \subseteq X$ are *separated* if
$\overline{A} \cap B = \emptyset$ and $A \cap \overline{B} = \emptyset$. A space
$X$ is **completely normal** if for any two separated sets $A, B \subseteq X$
there are disjoint open sets $U \supseteq A$ and $V \supseteq B$.

Equivalently, every subspace of $X$ is [normal](normal.md).

- Suppose that $X$ is completely normal, let $S \subseteq X$, and let $A$ and
  $B$ be disjoint sets closed in $S$. The closure of $A$ in $S$ is
  $\overline{A} \cap S = A$, so $\overline{A} \cap B = \overline{A} \cap S \cap B
  = A \cap B = \emptyset$, and in the same way $A \cap \overline{B} = \emptyset$.
  So $A$ and $B$ are separated in $X$. If $U \supseteq A$ and $V \supseteq B$ are
  disjoint open sets of $X$, then $U \cap S$ and $V \cap S$ are disjoint open
  sets of $S$ containing $A$ and $B$.
- Suppose that every subspace of $X$ is normal, and let $A$ and $B$ be
  separated. The set $S = X \setminus (\overline{A} \cap \overline{B})$ is open,
  and it contains $A$ and $B$, since $A \cap \overline{B} = \emptyset$ and
  $\overline{A} \cap B = \emptyset$. The closures $\overline{A} \cap S$ and
  $\overline{B} \cap S$ of $A$ and $B$ in $S$ are disjoint closed sets of $S$.
  Since $S$ is normal, they have disjoint neighbourhoods $U$ and $V$ open in
  $S$. As $S$ is open in $X$, the sets $U$ and $V$ are open in $X$, and they
  contain $A$ and $B$.

The second argument uses only the normality of the open subspace $S$, so $X$ is
completely normal exactly when every open subspace of $X$ is normal.

## Motivation

A subspace of a [normal](normal.md) space need not be normal, and complete normality repairs this: it is [inherited by every subspace](../theorems/subspace-completely-normal.md). Every [perfectly normal](../theorems/perfectly-normal-implies-completely-normal.md) space is completely normal, and so is every [linearly orderable](../theorems/linearly-orderable-implies-completely-normal.md) one. The [Tychonoff plank](../spaces/tychonoff-plank/index.md) is normal but not completely normal: removing its corner point gives the [deleted Tychonoff plank](../spaces/deleted-tychonoff-plank/index.md), which is not normal.

## Conventions

- Completely normal spaces are also called *hereditarily normal*.
- Some authors call this property T₅ and use "completely normal" for completely
  normal T₁ spaces. Others use "completely normal" for this property and T₅ for
  completely normal T₁ spaces.
