---
name: Rational acyclicity in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: rationally-acyclic
status: lean
lean: TopologyByExample.PrivateExtension.rationallyAcyclic_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ is
[rationally acyclic](../properties/rationally-acyclic.md) if and only if $X$ is.

## Proof

The projection is a [homotopy equivalence](private-extension-acyclic.md).
It induces isomorphisms on reduced rational homology in every degree. $\blacksquare$
