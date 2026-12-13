---
name: Every space with a generic point is locally path connected
kind: implication
hypotheses: [has-generic-point]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.HasGenericPoint.locally_path_connected
---
## Statement

Every space with a generic point is locally path connected.

## Proof

Every nonempty open subspace contains the generic point and has it as a
generic point, since each relatively open subset is open in the whole space.
Therefore every nonempty open subspace is
[contractible](has-generic-point-implies-contractible.md) and hence
[path connected](contractible-implies-path-connected.md). $\blacksquare$
