---
name: H-closed spaces are precisely the absolutely closed Hausdorff spaces
kind: general
concerns:
  properties: [h-closed, t2]
status: lean
lean: TopologyByExample.HClosedSpace.iff_isClosed_range
---
## Statement

A [Hausdorff](../properties/t2.md) space $X$ is [H-closed](../properties/h-closed.md)
if and only if every embedding of $X$ into a Hausdorff space has closed image.

## Proof

*From H-closedness to closed images.* This follows from the
[closed image theorem](quasi-h-closed-closed-images.md) for continuous maps.

*From closed images to H-closedness.* Suppose $X$ is not H-closed.
Choose an ultrafilter $\mathcal F$ on $X$ without a [$\theta$-limit](quasi-h-closed-ultrafilters.md).
Adjoin a point $p$ to $X$. Declare a set $O$ open if $O\cap X$ is open in $X$
and, whenever $p\in O$, the trace $O\cap X$ belongs to $\mathcal F$.
These sets form a topology by closure of the filter under finite intersections and supersets.
The inclusion of $X$ is an open embedding.

Two points of $X$ still have disjoint open neighbourhoods when distinct.
For $x\in X$ take an open neighbourhood $U$ of $x$ in $X$ with
$\overline U\notin\mathcal F$. Its closure here is taken in $X$.
Then $U$ and $\{p\}\cup(X\setminus\overline U)$ separate $x$ and $p$.
The extension is Hausdorff, yet every neighbourhood of $p$ meets $X$.
This contradicts closedness of the embedded copy. $\blacksquare$
