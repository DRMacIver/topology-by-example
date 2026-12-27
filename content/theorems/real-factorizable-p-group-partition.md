---
name: 'Clopen partitions of real-factorizable P-groups'
kind: general
status: lean
lean: TopologyByExample.TaggedRows.Factor.countable
concerns: {properties: [admits-topological-group-structure, p-space, t2]}
references:
  - source: arhangelskii-tkachenko-2008-topological-groups
    locator: 'Lemma 8.6.1, p. 551'
    note: 'A closely related property of locally finite families of open sets.'
---
## Statement

Every locally constant map from an
[$\mathbb R$-factorizable](real-factorization-narrow.md) P-group
to a set has countable range.

## Proof

First take a continuous real function. Factor it through a
continuous homomorphism onto a second countable Hausdorff group.
The kernel is open, since the identity of the image is a
$G_\delta$ point and the domain is a P-space. Only countably
many cosets are needed by
[$\omega$-narrowness](real-factorization-narrow.md), so the
function has countable range.

If a locally constant map took uncountably many values, assign
different real numbers to $\aleph_1$ of them and the value zero
to the rest. The composite would be continuous with uncountable
range. $\blacksquare$
