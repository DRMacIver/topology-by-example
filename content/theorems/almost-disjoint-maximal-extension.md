---
name: Every almost-disjoint family extends to a maximal one
kind: general
status: lean
lean: TopologyByExample.IsAlmostDisjointFamily.exists_maximal_extension
references:
- source: gillman-jerison
  locator: Problem 5I.1, p. 79
concerns:
  spaces:
  - mad-psi-space
---
## Statement

Every family of infinite subsets of $\mathbb N$ whose distinct members have finite intersection is contained in a maximal such family.

## Proof

Order the almost-disjoint families extending the given family by inclusion. The union of a nonempty chain is again such a family: each member is infinite, and any two members occur together in one family in the chain, so their intersection is finite. Zorn’s lemma gives a maximal element $\mathcal A$. If an infinite set $B$ met every member of $\mathcal A$ only finitely, it could be adjoined. Maximality would then give $B\in\mathcal A$, contradicting the finiteness of $B\cap B$. Thus every infinite set meets some member of $\mathcal A$ infinitely, which also prevents any further infinite set from being adjoined. $\blacksquare$
