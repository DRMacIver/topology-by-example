---
name: Attaching lines preserves local path connectedness
kind: transfer
operator: attached-lines
rule: all-implies
property: locally-path-connected
status: lean
lean: TopologyByExample.AttachedLines.locallyPathConnected
---
## Statement

If $X$ is [locally path connected](../properties/locally-path-connected.md),
then the space with [attached lines](../operators/attached-lines.md)
$L(X)$ is locally path connected.

## Proof

Let $C$ be a path component of an open set $U\subseteq L(X)$. On
each attached line the trace of $C$ is a union of path components
of the trace of $U$, since paths in the trace are paths in $U$.
The same holds on the zero section. All these traces of $U$ are open,
so their path components are open by local path connectedness of
the real line and of $X$. Thus $C$ is open by the two tests defining
the topology. $\blacksquare$
