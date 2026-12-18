---
value: true
status: lean
lean: TopologyByExample.RigidBaireMillerSet.rigidSpace
lean_proof: TopologyByExample.RigidBaireMillerSet.rigidSpace required_pos_ch
---
## Proof

Let $h$ be a homeomorphism of $R$ onto itself. Since
[every continuous map from $R$ to itself is constant or the identity](results/continuous-self-maps.md),
$h$ is constant or the identity. The space $R$ has at least two points (for instance $p_0$ and
$q_0$, which lie in different composants of $K$), so a constant map of $R$ is not injective and is
not a homeomorphism. Hence $h$ is the identity. $\blacksquare$

Since $R$ has at least two points and
[homogeneous rigid spaces have at most one point](../../theorems/homogeneous-rigid-implies-subsingleton.md),
$R$ is not homogeneous.
