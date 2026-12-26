---
name: Extending maps into totally path disconnected spaces across an unstable point
kind: general
concerns:
  properties: [metrizable, totally-path-disconnected]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.restriction
---
## Statement

Let $a$ be a [homotopically unstable point](unstable-point-localization.md)
of a metric space $X$ and put $Y=X\setminus\{a\}$. For each
[totally path disconnected](../properties/totally-path-disconnected.md)
space $D$, restriction gives a homeomorphism
$$
C(X,D)\longrightarrow C(Y,D)
$$
in the compact-open topologies. In particular every continuous map
$Y\to D$ extends uniquely across $a$.

## Proof

Write $i:Y\to X$ for the inclusion. As in the
[path component argument](unstable-point-path-components.md), take
$g:X\to Y$ such that $i\circ g$ and $g\circ i$ each carry every point
into its own path component. A continuous map into $D$ is constant
on each path component. Hence $f\mapsto f\circ g$ inverts restriction.
Both operations are continuous, since precomposition pulls the
compact-open condition $f(K)\subseteq U$ back to the condition
on the compact image of $K$. $\blacksquare$
