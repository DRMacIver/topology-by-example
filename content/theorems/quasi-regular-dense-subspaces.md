---
name: Dense inducing maps and quasi-regularity
kind: general
concerns:
  properties: [quasi-regular]
status: lean
lean: TopologyByExample.QuasiRegularSpace.of_denseEmbedding
---
## Statement

Suppose $f:X\to Y$ has dense image and $X$ carries the topology induced by $f$.
If $Y$ is [quasi-regular](../properties/quasi-regular.md), so is $X$.
In particular, dense subspaces inherit quasi-regularity.

## Proof

Write a nonempty open set in $X$ as $f^{-1}(U)$ with $U$ open in $Y$.
Choose a nonempty open $V$ with $\overline V\subseteq U$.
By density $f^{-1}(V)$ is nonempty. Its closure lies in
$f^{-1}(\overline V)\subseteq f^{-1}(U)$ by continuity. $\blacksquare$
