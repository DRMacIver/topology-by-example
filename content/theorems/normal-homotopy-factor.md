---
name: Homotopy extension through a closed embedding
kind: general
concerns: {properties: [normal, t1]}
status: lean
lean: TopologyByExample.NormalHomotopy.of_factor
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md) space $X$,
put $I=[0,1]$ and write $H=(A\times I)\cup(X\times\{0\})$.
Suppose $p:H\to Z$ and $q:Z\to Y$ are continuous and $Y$ is an
[absolute neighbourhood retract for normal spaces](normal-anr-extensor.md).

Let $e:Z\to T$ be a closed embedding in a normal
[T₁](../properties/t1.md) space. If $e\circ p$ extends continuously
to $X\times I$, so does $q\circ p$.

## Proof

The map $q\circ e^{-1}$ on $e(Z)$ extends to a continuous map $r$
on an open neighbourhood $U$ of $e(Z)$ in $T$ by the
[neighbourhood extension property](normal-anr-extensor.md).
If $G:X\times I\to T$ extends $e\circ p$, then $r\circ G$ extends
$q\circ p$ on the open set $G^{-1}(U)$ containing $H$.
[Shrinking the time coordinate](normal-homotopy-shrink.md) finishes
the proof. $\blacksquare$
