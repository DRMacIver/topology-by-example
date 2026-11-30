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

Equivalently, every nontrivial filter that is closed under countable
intersections has a cluster point. (If such a filter has no cluster point, the
complements of the closures of its members form an open cover with no countable
subcover. Conversely, if an open cover has no countable subcover, the
complements of countable unions of its members generate such a filter with no
cluster point.) A space is *hereditarily Lindelöf* if every subspace is
Lindelöf; this is a stronger property.

## Conventions

- Some authors include regularity in the definition of a Lindelöf space.
- The property is also called *finally compact*, the usual term in the Russian
  literature.
