---
value: false
status: lean
lean: TopologyByExample.SuslinCantorCone.Conditional.not_biconnectedSpace
---
## Proof

Fix $c \in C$ and consider the continuous map $r : S \to X$ defined by $r(s) = q(c, s)$. It is nonconstant, since $h(r(a)) = a \ne b = h(r(b))$.

The interval $S = [a, b]$ is a complete densely ordered space in its order topology, so it is connected and locally connected (its open intervals are connected and form a base). Because $X$ is [Hausdorff](results/t2.md) and [every continuous map from a connected, locally connected space into a Hausdorff biconnected space is constant](../../theorems/continuous-maps-into-hausdorff-biconnected-spaces.md), $X$ cannot be biconnected. $\blacksquare$
