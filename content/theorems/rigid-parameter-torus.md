---
name: A countable torus in the rigid parameter space
kind: general
concerns:
  properties: [semilocally-simply-connected, finitely-generated-fundamental-group, finitely-generated-homology]
  spaces: [rigid-parameter-space]
status: lean
lean: TopologyByExample.GateRigid.torus_retract
---
## Statement

The countable torus $(S^1)^{\mathbb N}$ is a retract of the
[rigid parameter space](../spaces/rigid-parameter-space/index.md) $B$.

## Proof

Fix the parameter sequence at zero. For $z=(z_k)_k$ put
$m_{(i,a,b,k)}=(z_k,0)$ whenever $a\le0\le b$ and put $m_j=(1,1)$
in the remaining cells. This defines a continuous map into $B$
since each coordinate is continuous. Its continuous left inverse
reads the circle coordinates of the cells indexed by $(0,0,0,k)$.
$\blacksquare$
