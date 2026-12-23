---
name: Lindelöf
aliases: [finally compact]
cross_ids:
  steen-seebach: lindelof
  pi-base: P000018
  mathlib: LindelofSpace
lean: LindelofSpace X
lean_invariant: TopologyByExample.Homeomorph.lindelofSpace_iff
definition_note:
  note: >-
    The prose defines the Lindelöf property by open covers; the formal definition says that every
    proper filter closed under countable intersections has a cluster point (the page's
    "Equivalently" form). They agree: isLindelof_univ_iff identifies LindelofSpace X with
    IsLindelof univ, and isLindelof_iff_countable_subcover shows that this is the countable
    subcover property.
  lean: [isLindelof_univ_iff, isLindelof_iff_countable_subcover]
references:
  - {source: steen-seebach-2e, locator: "p. 19", note: "definition"}
  - {source: engelking, locator: "Section 3.8, p. 192", note: "defines Lindelöf spaces to be regular"}
  - {source: steen-seebach-2e, locator: "p. 162", note: "the name \"finally compact\""}
forms:
  adjective: Lindelöf
  predicate: is Lindelöf
  negation: is not Lindelöf
  plural: are Lindelöf
  plural_negation: are not Lindelöf
---
## Definition

A space $X$ is **Lindelöf** if every open cover of $X$ has a countable
subcover.

A *proper filter* on $X$ is a nonempty family $\mathcal{F}$ of nonempty subsets
of $X$ that is closed under finite intersections and supersets. A *cluster
point* of $\mathcal{F}$ is a point lying in $\overline{F}$ for every
$F \in \mathcal{F}$.

Equivalently, every proper filter on $X$ that is closed under countable
intersections has a cluster point.

- If a proper filter $\mathcal{F}$ closed under countable intersections has no
  cluster point, then $\{X \setminus \overline{F} : F \in \mathcal{F}\}$ is an
  open cover of $X$. No countable subfamily covers $X$: the empty subfamily
  cannot cover $X$ because $\mathcal{F}$ contains a nonempty subset of $X$, and
  for any nonempty countable subfamily $\mathcal{G} \subseteq \mathcal{F}$, the
  intersection $\bigcap_{F \in \mathcal{G}} F$ belongs to $\mathcal{F}$ and is
  therefore nonempty, so
  $\bigcup_{F \in \mathcal{G}} (X \setminus \overline{F}) = X \setminus \bigcap_{F \in \mathcal{G}} \overline{F} \ne X$.
- Conversely, if an open cover $\mathcal{U}$ of $X$ has no countable subcover,
  then $X$ is nonempty and the complements of countable unions of members of
  $\mathcal{U}$ are nonempty and closed under countable intersections. The
  subsets of $X$ containing at least one such complement therefore form a proper
  filter closed under countable intersections. For each $x \in X$, some
  $U \in \mathcal{U}$ contains $x$ and is disjoint from the filter member
  $X \setminus U$, so $x \notin \overline{X \setminus U}$; thus the filter has
  no cluster point.

## Motivation

The Lindelöf property is the countable analogue of [compactness](compact.md): every open cover has a countable subcover. Every [σ-compact](../theorems/sigma-compact-implies-lindelof.md) space and every [second countable](../theorems/second-countable-implies-lindelof.md) space is Lindelöf. With regularity it gives strong separation, since every [regular Lindelöf space is normal](../theorems/regular-lindelof-implies-normal.md) and even [paracompact](../theorems/regular-lindelof-implies-paracompact.md). It is not preserved by products: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is Lindelöf, while its square, the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md), is not.

## Conventions

- Some authors include [regularity](regular.md) in the definition of a Lindelöf
  space.
- The property is also called *finally compact*, the usual term in the Russian
  literature.
