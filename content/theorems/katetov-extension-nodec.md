---
name: Nowhere dense sets in Katětov extensions
kind: transfer
operator: katetov-extension
rule: iff-all
property: nodec
status: lean
lean: TopologyByExample.KatetovExtension.nodec_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$ is
[nodec](../properties/nodec.md) if and only if $X$ is nodec.

## Proof

A nowhere dense set $A$ in the extension has nowhere dense trace on
the [open subspace](katetov-extension-embedding.md) $X$. If $X$ is
nodec, $X\setminus A$ is dense and open in $X$. Every free open trace
contains it. Thus the complement of $A$ in the extension is open,
including at its added points.

Conversely a nowhere dense set of $X$ is nowhere dense in the
extension since $X$ is open and [dense](katetov-extension-dense.md).
If the extension is nodec this set is closed there, hence in $X$.
$\blacksquare$
