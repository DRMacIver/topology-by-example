---
name: Well-ordered neighbourhood bases in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: well-based
status: lean
lean: TopologyByExample.PrivateExtension.wellBased_iff
---
## Statement

The [private extension](../operators/private-extension.md) is well-based
if and only if $X$ is well-based.

## Proof

At an original point, take inverse images under projection of a
neighbourhood base well-ordered by reverse inclusion. These form such a
base in the extension. Each leaf is isolated. Conversely, intersect the
members of a well-ordered base at an original point with $X$ to obtain
a well-ordered base there. $\blacksquare$
