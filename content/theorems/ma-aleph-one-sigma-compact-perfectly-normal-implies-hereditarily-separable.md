---
name: 'Under $\mathsf{MA}(\aleph_1)$, perfectly normal σ-compact spaces are hereditarily separable'
kind: implication
axioms: [martins-axiom-aleph-one]
hypotheses: [sigma-compact, perfectly-normal]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.hereditarilySeparableSpace_of_sigmaCompact_perfectlyNormal_of_maAlephOne
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
Every [perfectly normal](../properties/perfectly-normal.md)
[σ-compact](../properties/sigma-compact.md) space is
[hereditarily separable](../properties/hereditarily-separable.md), hence
[separable](hereditarily-separable-implies-separable.md).

## Proof

Write $X=\bigcup_{n\in\mathbb N}K_n$ with each $K_n$ compact. Perfect normality
is hereditary, so $K_n$ is perfectly normal. Identify points of $K_n$ that
belong to exactly the same open sets. The quotient is compact and $T_0$.
Open and closed sets correspond under inverse image, since every open or
closed set is a union of equivalence classes. Thus normality and the
$G_\delta$ property of closed sets pass to the quotient. It is Hausdorff,
since distinct points differ in membership of some closed set and hence,
by writing that set as a countable intersection of open sets, each has
an open neighbourhood missing the other. Normality then separates their
closed singletons.

By the [compact Hausdorff case](ma-aleph-one-compact-t2-perfectly-normal-implies-hereditarily-separable.md)
the quotient is hereditarily separable. For a subspace $A\subseteq X$,
choose a countable dense set in the image of $A\cap K_n$ and lift each
of its points to one representative in $A\cap K_n$. These representatives
are dense there because all open sets are unions of classes. Their union
over $n$ is countable and dense in $A$. $\blacksquare$
