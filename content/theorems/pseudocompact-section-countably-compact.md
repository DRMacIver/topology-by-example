---
name: 'Detecting countable compactness by isolated marks'
kind: general
concerns:
  properties: [pseudocompact, countably-compact]
status: lean
lean: TopologyByExample.StarCover.countablyCompact_of_marks
---
## Statement

Suppose $p:Y\to X$ is continuous and has a section $s:X\to Y$
such that each singleton $\{s(x)\}$ is clopen. If $Y$ is
[pseudocompact](../properties/pseudocompact.md), then $X$ is
[countably compact](../properties/countably-compact.md).

## Proof

Suppose a sequence in $X$ has no cluster point. Its range $A$ is
infinite since no point occurs infinitely often. Each point has a
neighbourhood containing only finitely many terms. Hence $s[A]$ is
[closed](clopen-marks-closed-image.md). This gives an infinite
closed set of isolated points,
[contradicting pseudocompactness](closed-discrete-isolated-not-pseudocompact.md). $\blacksquare$
