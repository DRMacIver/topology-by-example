---
name: Core-compactness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: core-compact
status: lean
lean: TopologyByExample.QuotientCoverTests.coreCompact_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [core-compact](../properties/core-compact.md) if and only if $X$ is.

## Proof

Write $q:X\to Q$ for the quotient map. Every open set of $X$ is a
union of fibres, so taking inverse images gives a bijection from
the open sets of $Q$ onto those of $X$. It preserves and reflects
inclusions and unions. Thus an open cover of $U\subseteq Q$ has
finitely many members covering $V\subseteq U$ exactly when its
inverse image has finitely many members covering $q^{-1}(V)$.

It follows that $V\ll U$ holds for open sets in $Q$ precisely when
$q^{-1}(V)\ll q^{-1}(U)$. The requirement that each open set be the
union of the open sets way below it therefore passes both ways.
$\blacksquare$
