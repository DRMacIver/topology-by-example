---
name: Well-filteredness is invariant under the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: well-filtered
status: lean
lean: TopologyByExample.KolmogorovQuotient.wellFilteredSpace_iff
---
## Statement

A space $X$ is [well-filtered](../properties/well-filtered.md) if and only if its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) is well-filtered.

## Proof

Let $q:X\to Q$ be the quotient map. Inverse image under $q$ gives a
bijection between the open sets of $Q$ and those of $X$. It preserves
arbitrary intersections, so it also gives a bijection between the
saturated sets, which are precisely the intersections of open sets.
Since $q$ is onto, these correspondences preserve and reflect inclusion.

For any $K\subseteq Q$, an open cover of $K$ pulls back to an open
cover of $q^{-1}(K)$, and every open cover of $q^{-1}(K)$ arises this
way. The same subfamilies cover on either side. Thus $K$ is compact
exactly when $q^{-1}(K)$ is compact.

Consequently the nonempty filtered families of compact saturated sets
correspond. For any such family and any open set, both the inclusion
of the intersection in the open set and the inclusion of any one member
in it are equivalent to the corresponding inclusions on the other side.
This proves the equivalence. $\blacksquare$
