---
name: The strong Choquet game on Baire coherent core-compact $d$-spaces of size $\aleph_1$
kind: implication
hypotheses: [cardinality-aleph-one, core-compact, coherent, d-space, baire]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.StronglyChoquetSpace.of_baire_alephOne
---
## Statement

A [Baire](../properties/baire.md)
[core-compact](../properties/core-compact.md)
[coherent](../properties/coherent.md) [$d$-space](../properties/d-space.md)
of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
is [strongly Choquet](../properties/strongly-choquet.md).

## Proof

At a marked point of an open set $U$, reply with an open neighbourhood
$V$ of the point with $V\ll U$, using core compactness. The replies form
a decreasing sequence of nonempty open sets with $V_{n+1}\ll V_n$.

Suppose their intersection is empty. For each $n$ there is an $m$ with
$V_n\not\subseteq\overline{V_m}$. Indeed, otherwise all the open sets
$V_m\cup(X\setminus\overline{V_n})$ would be dense, and their intersection
would meet $V_n$ by the Baire property.

Choose $u_n\in V_n\setminus\overline{V_m}$ for such an $m$. No term is
a cluster point of the sequence, since the tail from $m$ lies in $V_m$.
The [thinning argument for the semiregular case](aleph-one-coherent-core-compact-choquet.md)
now applies. Once such a sequence is available, the argument only uses
the cardinality bound, coherence, the $d$-space property and the relations
$V_{n+1}\ll V_n$. It gives a directed set meeting every $V_n$, whose
supremum belongs to all of them. This contradicts the assumption that
their intersection is empty. $\blacksquare$
