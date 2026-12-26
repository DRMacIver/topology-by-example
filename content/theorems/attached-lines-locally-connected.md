---
name: "Local connectedness after attaching lines"
kind: transfer
operator: attached-lines
rule: iff-all
property: locally-connected
status: lean
lean: TopologyByExample.AttachedLines.locallyConnectedSpace_iff
---
## Statement

The space $L(X)$ with [attached lines](../operators/attached-lines.md)
is [locally connected](../properties/locally-connected.md) if and only if
$X$ is.

## Proof

*If $X$ is locally connected.* For a component of an
open set in $L(X)$, the trace on each line is a union of components
of the open trace on that line. The same holds on the zero section.
All these traces are open, making the component open.

*If $L(X)$ is locally connected.* The projection onto $X$ has a continuous section, so it is a quotient
map. Local connectedness passes to quotient spaces. Indeed the inverse
image of a component of an open set is a union of components of its
open inverse image and is therefore open when the domain is locally
connected. $\blacksquare$
