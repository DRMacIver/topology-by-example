---
name: The sign projection is a double covering
status: lean
lean: TopologyByExample.SignTriples.quotient_covering
order: 2
---
## Statement

The projection $q$ from the [nonzero sign triples](../../nonzero-sign-triples/index.md)
to the [antipodal quotient](../index.md) is a covering with two sheets
exchanged by sign reversal.

## Proof

Sign reversal preserves the order and is a homeomorphism. By the
[description of the fibres](fibres.md), for each open set $U$ the
inverse image of $q(U)$ is the open set $U\cup(-U)$, so $q$ is open.

For a nonzero triple $v$ let $U$ be its principal upper set. Each triple
in $U$ agrees with $v$ at its nonzero coordinates, so $U$ misses $-U$.
The projection maps each of these disjoint open sets bijectively and
openly onto $q(U)$, giving an evenly covered neighbourhood of $q(v)$.
$\blacksquare$
