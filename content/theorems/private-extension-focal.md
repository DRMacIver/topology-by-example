---
name: Focal points in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: has-focal-point
status: lean
lean: TopologyByExample.PrivateExtension.hasFocalPoint_iff
---
## Statement

The [private extension](../operators/private-extension.md) has a focal
point if and only if the original space does.

## Proof

Every open neighbourhood of a focal point of the original space in
the extension contains the entire original space and therefore all
its leaves. Conversely, the projection is a continuous surjection,
so the image of a focal point is focal. $\blacksquare$
