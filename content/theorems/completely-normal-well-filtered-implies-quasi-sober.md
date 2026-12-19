---
name: Completely normal well-filtered spaces are quasi-sober
kind: implication
hypotheses: [completely-normal, well-filtered]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.FiniteUpperCones.quasiSober_of_wellFiltered
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[well-filtered](../properties/well-filtered.md) space is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be a nonempty irreducible closed set. Its points are totally ordered
by the specialisation preorder up to topological indistinguishability.
Indeed, incomparable points would have disjoint neighbourhoods by
complete normality, contradicting irreducibility.

Thus the principal upper sets of points in $F$ form a filtered family
of compact saturated sets. Each meets $F$, so well-filteredness applied
to the open complement of $F$ gives a common point $p$ in $F$.
Every point of $F$ then belongs to the closure of $\{p\}$, giving
$F=\overline{\{p\}}$. $\blacksquare$
