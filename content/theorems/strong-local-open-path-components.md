---
name: "Open path components and strong local homogeneity imply local path connectedness"
kind: implication
hypotheses: [strongly-locally-homogeneous, open-path-components]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.StrongLocalPaths.of_open_paths
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space with [open path components](../properties/open-path-components.md)
is [locally path connected](../properties/locally-path-connected.md).

## Proof

Let $V$ be open and $x\in V$. If the path component of $x$ in $V$
were not a neighbourhood of $x$, it would be the
[whole path component of $x$](strong-local-path-component.md) in the
ambient space, which is open by hypothesis. Thus each path component
of $V$ is a neighbourhood of every one of its points, hence open.
These path connected open sets form a base. $\blacksquare$
