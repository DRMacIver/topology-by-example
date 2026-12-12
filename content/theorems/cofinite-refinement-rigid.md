---
name: Rigidity of the cofinite refinement implies rigidity of the space
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.rigid, arg1.rigid]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectRigidSpace
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is
[rigid](../properties/rigid.md), then $X$ is rigid.

## Proof

Every homeomorphism of $X$ also acts on the refinement, so it must act as the
identity. $\blacksquare$
