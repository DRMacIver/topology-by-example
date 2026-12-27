---
name: Homotopic equivalences induce the same parameter action
kind: general
concerns:
  properties: [path-connected, contractible]
  spaces: [rigid-parameter-space]
status: lean
lean: TopologyByExample.GateRigid.parameterHomeomorph_congr
---
## Statement

Homotopic self-equivalences of the
[rigid parameter space](../spaces/rigid-parameter-space/index.md)
induce the same [parameter homeomorphism](rigid-parameter-equivalences.md).

## Proof

If $e$ and $f$ are homotopic and $g$ is a homotopy inverse of
$e$, then $gf$ is homotopic to the identity. Hence $pgf=p$ by
[rigidity](rigid-parameter-open.md). The parameter action of $g$
is inverse to that of $e$, so $pf=pe$. Surjectivity of $p$
gives equality of the actions. $\blacksquare$
