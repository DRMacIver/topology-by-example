---
name: 'Small circles lift through open closed maps with finite fibres'
kind: general
concerns: {properties: [metrizable, t2, locally-connected, finite]}
status: lean
lean: TopologyByExample.mem_circleAccumulation_of_open_closed
---
## Statement

Suppose $X$ is metrisable, $Y$ Hausdorff and $f:X\to Y$ continuous,
open and closed with finite fibres. If every neighbourhood of $f(x)$
contains an embedded circle, then so does every neighbourhood of $x$.

## Proof

Given a neighbourhood $U$ of $x$, choose $K\subseteq U$ and the
neighbourhood $V$ of $f(x)$ as in the
[local connectedness argument](open-closed-lift-local-connectedness.md).
Take an embedded circle $C\subseteq V$. The restriction
$A=K\cap f^{-1}(C)\to C$ is an open closed surjection with finite
fibres. Its domain is compact. Indeed, a finite part of any open
cover suffices to cover a fibre, and by closedness it then covers
all fibres over a neighbourhood of that value. Now use compactness
of $C$.

The space $A$ is [locally connected](open-closed-lift-local-connectedness.md).
Each component is therefore clopen and maps onto $C$ since its image
is nonempty and clopen. Choose such a component $D$. This compact
connected locally connected metric space is
[locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md).
If $U$ contained no circle, then $D$ would be
[contractible](no-circle-contraction.md). But the restriction
$D\to C$ is an [essential map](open-map-onto-circle.md), a contradiction. $\blacksquare$
