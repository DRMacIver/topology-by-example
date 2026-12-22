---
name: Vanishing Euler characteristic in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: euler-characteristic-zero
status: lean
lean: TopologyByExample.PrivateExtension.euler_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
has [Euler characteristic zero](../properties/euler-characteristic-zero.md)
if and only if $X$ does.

## Proof

The projection is a [homotopy equivalence](private-extension-acyclic.md).
The rational homology groups are therefore isomorphic degree by degree.
This preserves finiteness of total dimension and the alternating sum
of the Betti numbers whenever that dimension is finite. $\blacksquare$
