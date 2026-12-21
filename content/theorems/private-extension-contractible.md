---
name: Contractibility in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: contractible
status: lean
lean: TopologyByExample.PrivateExtension.contractible_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ is
[contractible](../properties/contractible.md) if and only if $X$ is.

## Proof

Projection to the original space is a
[homotopy equivalence](private-extension-acyclic.md).
Composing a contraction on either space with the two maps of this
equivalence gives a homotopy from their composite to a constant map.
The composite is homotopic to the identity. $\blacksquare$
