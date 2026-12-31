---
name: 'Under $\mathsf{PFA}$ and $\mathfrak c=\aleph_2$, countably tight finite-dimensional $R_0$ $k_2$-spaces are pseudoradial'
kind: implication
hypotheses: [k2-space, countable-tightness, finite-dimensional, r0]
conclusion: pseudoradial
axioms: [pfa, continuum-aleph-two]
status: lean
lean: TopologyByExample.PfaPseudoradial.finite_dimension
lean_proof: "TopologyByExample.PfaPseudoradial.finite_dimension (TopologyByExample.SetTheory.PFAFor.base a1) a2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
Every [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) [$k_2$-space](../properties/k2-space.md)
of [countable tightness](../properties/countable-tightness.md)
is [pseudoradial](../properties/pseudoradial.md).

## Proof

Otherwise take a [filter converging to all terms of a sequence](pfa-pseudoradial-many-limits.md)
$(x_n)$ in which each term has a neighbourhood missing every later term.
The point closures are pairwise disjoint, since in an $R_0$ space any two
points with intersecting closures have identical neighbourhoods.

Let $\dim X\le d$. For $0\le i\le d+1$, let $U_i$ be the complement of
the union of the other $d+1$ point closures among the first $d+2$ terms.
These sets cover $X$. Any open shrinking that still covers $X$ must
keep $x_i$ in the $i$th member. Thus every member of the shrinking
belongs to the filter, so they have nonempty common intersection.
This contradicts the dimension bound. $\blacksquare$
