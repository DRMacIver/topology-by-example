---
name: Homotopic instability implies pseudo-instability on compact metric spaces
kind: general
concerns:
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.pseudoAvoids
---
## Statement

In a compact metric space, every
[homotopically unstable](unstable-point-localization.md) point is
[pseudo-unstable](pseudo-unstable-point-criterion.md).

## Proof

For a homotopically unstable point $p$ and $\varepsilon>0$, take a
homotopy $H$ moving each point less than $\varepsilon$ at all times,
starting at the identity and ending with a map missing $p$.
The map $t\mapsto H(\cdot,t)$ is continuous in the uniform metric
by compactness. Its image is a compact connected family in the
uniform $\varepsilon$-ball about the identity, since each displacement
function attains its maximum. Now apply the
[small connected family criterion](pseudo-unstable-point-criterion.md).
$\blacksquare$
