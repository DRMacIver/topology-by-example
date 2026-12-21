---
name: Asphericity of a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: aspherical
status: lean
lean: TopologyByExample.PrivateExtension.aspherical_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ is
[aspherical](../properties/aspherical.md) if and only if $X$ is.

## Proof

The projection to $X$ is a [homotopy equivalence](private-extension-acyclic.md).
It induces isomorphisms on all higher homotopy groups at a point and
its projection. As every point of $X$ has a lift, these groups vanish
at every basepoint on one side if and only if they do on the other.
$\blacksquare$
