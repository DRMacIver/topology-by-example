---
name: "The $S_3$-decorated suspension of a nonempty space is path connected"
kind: transfer
operator: s3-decorated-suspension
clauses:
  - [result.path-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.DecoratedSuspension.pathConnected
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) of a nonempty space is [path connected](../properties/path-connected.md).

## Proof

Collapsing the two components of the adjoined five-point poset $\{p\} \sqcup V_3$ to the two poles gives a strong
deformation retraction of $S_{S_3}(X)$ onto the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$, which is
[path connected](two-pole-extension-path-connected.md) because $X$ is nonempty. Every
point of $S_{S_3}(X)$ is joined by a path to its image in $S(X)$, so $S_{S_3}(X)$ is path
connected. $\blacksquare$
