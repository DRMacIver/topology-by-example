---
name: Projection of a uniform ultrafilter attachment onto its core
kind: general
status: lean
lean: TopologyByExample.UniformAttachment.continuous_project
concerns:
  operators: [ultrafilter-attachment]
  spaces: [uniform-ultrafilter-omega1]
---
## Statement

For each point $p$ of the [core](../spaces/uniform-ultrafilter-omega1/index.md)
$A$ of the [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$, the map $\mathcal U(X)\to A$ fixing $A$ pointwise
and sending all of $X$ to $p$ is continuous.

## Proof

The inverse image of a nonempty open set $V$ in $A$ is $V\cup X$
if $p\in V$ and $V$ otherwise. In both cases the core trace $V$
is large and the trace on $X$ is open. $\blacksquare$
