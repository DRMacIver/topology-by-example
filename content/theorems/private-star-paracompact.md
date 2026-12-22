---
name: Paracompactness of private stars
kind: transfer
operator: private-star
clauses:
  - [~result.paracompact, arg1.compact]
  - [~arg1.compact, result.paracompact]
status: lean
lean: TopologyByExample.PrivateStar.paracompact_iff
lean_proof: >-
  ⟨TopologyByExample.PrivateStar.paracompact_iff.mp,
  TopologyByExample.PrivateStar.paracompact_iff.mpr⟩
---
## Statement

The [private star](../operators/private-star.md) is paracompact if
and only if $X$ is compact.

## Proof

If $X$ is compact, the [star is compact](private-star-compact.md).
Conversely, given an open cover of $X$, expand each member $U$ to
$E(U)$ and adjoin $R$. Take a locally finite open refinement in the
star. Only finitely many members meet $R$, since it is the least
neighbourhood of $r$. Every member containing an original point $x$
meets $R$ at $x_1$. Thus finitely many members cover $X$, and the
corresponding original sets $U$ give a finite subcover. $\blacksquare$
