---
name: 'Detecting countable extent by isolated marks'
kind: general
concerns:
  properties: [star-lindelof, countable-extent]
status: lean
lean: TopologyByExample.StarCover.StarLindelof.countableExtent_of_marks
---
## Statement

Suppose $p:Y\to X$ is continuous and has a section $s:X\to Y$
such that each singleton $\{s(x)\}$ is clopen. If $Y$ is
[star-Lindelöf](../properties/star-lindelof.md), then $X$ has
[countable extent](../properties/countable-extent.md).

## Proof

Each closed discrete $A\subseteq X$ meets some neighbourhood of
each point of $X$ in at most one point. Thus $s[A]$ is
[closed](clopen-marks-closed-image.md). Its points are isolated,
so it is [countable](star-lindelof-closed-isolated.md). Since
$s$ is injective, $A$ is countable. $\blacksquare$
