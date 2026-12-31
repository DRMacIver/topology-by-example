---
name: 'The cluster points of the neighbourhood filter at $x$ converge to $x$ in countably paracompact nodec spaces'
kind: general
concerns:
  properties: [nodec, countably-paracompact]
status: lean
lean: TopologyByExample.Alpha.converges_clusterPt_of_nodec
---
## Statement

Let $x$ be a point of a [countably paracompact](../properties/countably-paracompact.md)
[nodec](../properties/nodec.md) space. The set $C(x)$ of points that
cannot be separated from $x$ by disjoint neighbourhoods converges to
$x$, meaning that every neighbourhood of $x$ misses only finitely
many of its points.

## Proof

The set $C(x)$ is
[countably compact](countably-paracompact-neighbourhood-cluster-points.md).
It is [nodec as a subspace](subspace-nodec.md), hence
[compact](nodec-countably-compact-imply-compact.md).

For an open neighbourhood $U$ of $x$, the difference $C(x)\setminus U$
is closed in $C(x)$ and lies in the boundary of $U$. This boundary is
nowhere dense and therefore
[discrete](nodec-iff-nowhere-dense-discrete.md). The difference is thus
compact and discrete, hence finite. $\blacksquare$
