---
name: A Kolmogorov quotient has countable tightness iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countable-tightness
status: lean
lean: TopologyByExample.KolmogorovQuotient.countablyTightSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [has countable tightness](../properties/countable-tightness.md) if and only if $X$ does.

## Proof

Closures commute with $q$ and $q^{-1}$. If $x \in \overline{A}$ in $X$, choosing one preimage in $A$ per point of a countable subset $C \subseteq q(A)$ witnessing $q(x) \in \overline{C}$ gives a countable witness in $A$; conversely, $q(C)$ witnesses $q(x) \in \overline{q(A)}$. $\blacksquare$
