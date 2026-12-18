---
name: "The asymmetric suspension of a nonempty path connected space is simply connected"
kind: transfer
operator: asymmetric-suspension
clauses:
  - [~arg1.path-connected, result.simply-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.DecoratedSuspension.simplyConnectedSpace_iff
lean_proof: "TopologyByExample.DecoratedSuspension.simplyConnectedSpace_iff.mpr"
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) of a nonempty [path connected](../properties/path-connected.md) space is
[simply connected](../properties/simply-connected.md).

## Proof

$S_{\mathrm{asym}}(X)$ deformation retracts onto the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$, which is
[simply connected](two-pole-extension-simply-connected.md) when $X$ is nonempty and path
connected. Simple connectedness is preserved by homotopy equivalence. $\blacksquare$
