---
name: "The asymmetric suspension of a nonempty space is path connected"
kind: transfer
operator: asymmetric-suspension
clauses:
  - [result.path-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.DecoratedSuspension.pathConnected
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) of a nonempty space is [path connected](../properties/path-connected.md).

## Proof

Collapsing the two components of the adjoined three-point poset $\{p\} \sqcup \{q_0 < q_1\}$ to the two poles gives a strong
deformation retraction of $S_{\mathrm{asym}}(X)$ onto the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$, which is
[path connected](two-pole-extension-path-connected.md) because $X$ is nonempty. Every
point of $S_{\mathrm{asym}}(X)$ is joined by a path to its image in $S(X)$, so $S_{\mathrm{asym}}(X)$ is path
connected. $\blacksquare$
