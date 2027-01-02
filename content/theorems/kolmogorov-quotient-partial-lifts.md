---
name: Partial lifts and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: partial-lifts
status: lean
lean: TopologyByExample.LiftedGroups.quotient_iff
---
## Statement

A space admits [partial lifts of its fundamental groups](../properties/partial-lifts.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

The two spaces are [homotopy equivalent](kolmogorov-quotient-homotopy-equivalence.md).
Each direction of the equivalence induces an isomorphism of fundamental
groups at every basepoint. Given such an isomorphism $e:G\to H$ and a
finite set $S\subseteq G$, take a partial lift in $H$ for $e(S)$.
Precompose it with $e$ and relabel each free generator $h$ by $e^{-1}(h)$.
The resulting words evaluate to the required elements on $S$ and preserve
multiplication whenever $a,b,ab\in S$. $\blacksquare$
