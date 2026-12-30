---
name: The space has size $\mathfrak c$, extent $\aleph_1$ and $2^{\aleph_1}$ homeomorphisms
status: lean
lean: TopologyByExample.Independence.TaggedCorson.sizes
order: 1
---
## Statement

The [punctured tagged Corson space](../index.md) has cardinality
$\mathfrak c$, its largest closed discrete subspaces have cardinality
$\aleph_1$, and its homeomorphism group has cardinality $2^{\aleph_1}$.

## Proof

Every support is countable and nonempty, so can be listed by a sequence
in $\omega_1\times\mathbb N$. This gives the upper bound
$\aleph_1^{\aleph_0}\le\mathfrak c^{\aleph_0}=\mathfrak c$.
Conversely, vary all positive tags over one fixed vertex while keeping
tag zero present and all other rows empty. This gives a copy of the
Cantor set.

There are $\aleph_1$ tagged vertices, so the
[sharp extent bound](../../../theorems/punctured-ccc-complex-sharp-extent.md)
gives the second claim. For the third claim apply the
[homeomorphism group calculation](../../../theorems/tagged-supports-homeomorphism-group.md)
to the original $\aleph_1$ vertices. $\blacksquare$
