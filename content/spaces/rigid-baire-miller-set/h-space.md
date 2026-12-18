---
value: false
status: lean
lean: TopologyByExample.RigidBaireMillerSet.not_hSpace
lean_proof: TopologyByExample.RigidBaireMillerSet.not_hSpace required_pos_ch
---
## Proof

Suppose that $e \in R$ and a continuous map $\mu \colon R \times R \to R$ form an H-space structure
on $R$. The space $R$ is Hausdorff, being [metrizable](metrizable.md), and
[biconnected](biconnected.md), so it is
[totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md).
A homotopy $H$ from $x \mapsto \mu(e, x)$ to the identity gives, for each $x \in R$, a path
$t \mapsto H(t, x)$ from $\mu(e, x)$ to $x$, so $\mu(e, x) = x$. In the same way $\mu(x, e) = x$
for every $x \in R$.

The points $p_\alpha$, $\alpha < \omega_1$, are pairwise distinct, since each lies outside the
composants of the earlier ones; so $R$ has at least three points, and there are distinct points
$x, y \in R$, both different from $e$. Since
[every continuous map from $R$ to itself is constant or the identity](results/continuous-self-maps.md),
the continuous map $z \mapsto \mu(x, z)$ is constant or the identity. It is not the identity, since
it sends $e$ to $\mu(x, e) = x \ne e$; so it is constant with value $x$. In the same way
$z \mapsto \mu(z, y)$ is constant with value $\mu(e, y) = y$. Hence $x = \mu(x, y) = y$, a
contradiction. $\blacksquare$
