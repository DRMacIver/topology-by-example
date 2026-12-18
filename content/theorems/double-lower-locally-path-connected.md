---
name: Local path connectedness of double lower Vietoris extensions
kind: transfer
operator: double-lower
clauses:
  - [result.locally-path-connected]
status: lean
lean: TopologyByExample.DoubleLower.locallyPathConnected
---
## Statement

Every [double lower Vietoris extension](../operators/double-lower.md)
is locally path connected.

## Proof

Let $U$ be open. All base points in $U$ belong to a single path
component if there are any. Indeed, for two such points $x,y$ the
point corresponding to $\{x,y\}$ in the first sheet lies in every
neighbourhood of either. This follows from upward closure in the
lower Vietoris topology. A path from $x$ to $y$ can take this common
value at every interior time.

Each sheet is locally path connected by
[local path connectedness of the hyperspace](finite-lower-locally-path-connected.md)
and [preservation by private extensions](private-extension-locally-path-connected.md).
Thus the trace of any path component of $U$ on each sheet is open,
being a union of path components of the trace of $U$. On the base
its trace is either empty or the full trace of $U$. Moreover each
base point is joined within $U$ to its image on each sheet, again by
a path constant except at one endpoint. This verifies all the
conditions for the path component to be open. $\blacksquare$
